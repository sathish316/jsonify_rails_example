// Entry point for the TypeScript bundle, built by esbuild into
// app/assets/builds/application.js (see the "build" script in package.json).
//
// It loads the same libraries the old Sprockets manifest did: jQuery and the
// Rails unobtrusive JavaScript adapter (@rails/ujs replaces jquery_ujs).
import jQuery from "jquery";
import Rails from "@rails/ujs";

declare global {
  interface Window {
    $: JQueryStatic;
    jQuery: JQueryStatic;
  }
}

// Keep jQuery available as a global, as it was when Sprockets loaded it.
window.$ = window.jQuery = jQuery;

Rails.start();
