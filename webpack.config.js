'use strict';

var path = require('path');

module.exports = {
  context: __dirname,
  mode: 'development',
  entry: {
    duckhunt: './main.js',
  },
  output: {
    path: path.join(__dirname, 'dist'),
    filename: '[name].js',
    assetModuleFilename: '[name][ext]',
  },
  devtool: 'source-map',
  module: {
    rules: [
      {
        test: /\.js$/,
        exclude: /node_modules/,
        loader: 'babel-loader',
        options: {
          presets: ['@babel/preset-env'],
          cacheDirectory: true,
        },
      },
      {
        test: /\.(png|mp3|ogg)$/,
        type: 'asset/resource',
      },
    ]
  },
  resolve: {
    modules: ['node_modules'],
    extensions: ['.js', '.min.js'],
    fallback: {
      path: require.resolve('path-browserify'),
      url: require.resolve('url/'),
    },
  },
  devServer: {
    static: {
      directory: path.join(__dirname, 'dist'),
    },
    compress: true,
    allowedHosts: 'all',
    host: '0.0.0.0',
    port: 80,
  },
  plugins: [],
};