/* In-browser inference bridge for BoneScan AI.
   Loads the converted Keras model with TensorFlow.js and exposes
   window.bonesPredict(dataUrl) -> Promise<JSON string {probs:[...]}> */
(function () {
  var MODEL_URL = 'models/bones/model.json?v=3';
  var SIZE = 640;
  var modelPromise = null;

  function loadModel() {
    if (!modelPromise) {
      modelPromise = tf.loadGraphModel(MODEL_URL).catch(function (e) {
        modelPromise = null;
        throw e;
      });
    }
    return modelPromise;
  }

  function loadImage(src) {
    return new Promise(function (resolve, reject) {
      var img = new Image();
      img.onload = function () { resolve(img); };
      img.onerror = function () { reject(new Error('could not read the image')); };
      img.src = src;
    });
  }

  window.bonesPredict = async function (dataUrl) {
    try {
      var model = await loadModel();
      var img = await loadImage(dataUrl);
      var canvas = document.createElement('canvas');
      canvas.width = SIZE;
      canvas.height = SIZE;
      var ctx = canvas.getContext('2d');
      ctx.drawImage(img, 0, 0, SIZE, SIZE);
      var input = tf.browser.fromPixels(canvas).toFloat().div(255).expandDims(0);
      var output = model.execute(input);
      if (Array.isArray(output)) { output = output[0]; }
      var probs = Array.prototype.slice.call(await output.data());
      input.dispose();
      output.dispose();
      var boot = document.getElementById('boot');
      if (boot) { boot.remove(); }
      if (window.FB && window.FB.saveScan) { window.FB.saveScan({ probs: probs }); }
      return JSON.stringify({ probs: probs });
    } catch (e) {
      return JSON.stringify({ error: String((e && e.message) || e) });
    }
  };
})();
