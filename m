Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764140;
	b=S49gP4FtebynNjWdP8zO3xBJi5yf/ud50Kga03fB1F2nOJhEhAIk0FbkfDFce3nC9oHy
	 wou7dpp+vIDEB+svhcVu0+GHryIRW4sF6UNqZdldb2pp7twgitR+o+rFGBKB8U5jBjdfu
	 woiTqIyqDp8i2XuvGb+0q3q0kiZYf5dih318zMLUg4HQr7/CY5j3S+O6arGLKN/oVNJFa
	 LPrlAk5cDpIqWuZgnab1qVtdydQ1SJBGCmxh3Dyaywr/jfZgPv3cIwBWYsZk+w3HiZhIv
	 8dTtx+0SUTsexVAaYLasi4nY8i415646+Y9av22nkbh4dO8pwfxzNTT1C3JwFs7YdgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=w58TOqWa/Y1VkGT9bPNIKgkESsIBbp5GXEpiaTqQhbc=;
	b=EnmeVQhgKCQ2PnuGM/GPsiiVOCfH4kUtHWVmzRgJqXDMP+Y7oq+KI5AYYZl3hYG0fetA
	 41z8DUESJSqC9F1i+0oUB45x1Lw/YFQ4stD6N9WJUQbLo9x/1GXG/9iCfIxAjCw/cTbcM
	 vqAz218hZNGVMxVnBzR8/1NfLJ4Fnk3fNn0+2hhO8BUyaYT92TJJqFZAP8BcYt2UISfEY
	 NNHhSDCGJ6qvrJ6aGAtmyA0KH9AKuvKlmfWMThI6KQrW7sxSov+ycQ+Y/XakYyUaj39F7
	 SkwTV36FpD1KnavVWNE9BvXMeHhrOjgrlFQc8DRbMjZ6RMSMeqk1XM97R82jlY+OonA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kICdO1dG;
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134CB606A335
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 21:08:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 134CB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kICdO1dG
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7cc603a168fso65044137.3
        for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 13:08:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796764139; x=1797368939; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=w58TOqWa/Y1VkGT9bPNIKgkESsIBbp5GXEpiaTqQhbc=;
        b=kICdO1dGcl3n79LR4cim7/0yiU9fSR4YNhb/EaubK/MqLhGFRdX3yCnC23oKmi2yNY
         Z453WnMtgJhU9xqvtP5PycrCbssUBL5ayAEXgwKb/Nfr7u6rjuOv+Qxus/4zbSvAQop8
         04qEeV2dmqFTcQDxH57Udaq28jjBRud9imx9o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764139; x=1797368939;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=w58TOqWa/Y1VkGT9bPNIKgkESsIBbp5GXEpiaTqQhbc=;
        b=lMv1lhsEo2AX1mS8YhZBcB0SLs/scoL1JbQeEsha9VMZ7Bp/wXCtfu9o9ZNnEdzELa
         nQkJ4YzSHVkpenLQcvI/yQ34k/8B4qFu/4eBSiDq2opTmHjB2mMQn+ZJOq869hOLfKc6
         w/aJnZQBbPNd2yi/pRnj/nvgw1uxjdUNpXRx4H0Tsi6v/OM8E9l4RUH25U/er8edP08i
         Gz5bzm5esvXsKXoihSV5r3rtozc1eC6+T6Y9IPo7JcNH5c4pB84EjLn1AjGXOWp2HAGu
         dBiI6H5IueaFcusK3w9J2g35932Vx0F08mU73jPaGYH12zeWPYPhkEBWP3mLvfri3AFW
         A0Bw==
X-Forwarded-Encrypted: i=1; AL+hErHEQGUxdrKWfXbGMoWuudWCwv0LsMSeC5c1xqPUCLnH3hIuL7xNB1NvT8eTkniPIZVOPUnHgbKSS3M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsoGHqNIrJZPT1xFc4213NcxFUYuhemkhOrh2o9QG5uNnOJDbc
	UCmFVwB/MqtFuO+1gZznb3HSdBceszdXIa/zlJT37cUvIRBsi1+MqugEfYAUQ2UzLw==
X-Gm-Gg: AZFdTZcvlyZ17nzI7+bNukaNj/iasLuDdKedhFMRSkJjl5YSsluQKF7PDHup0AgELrF
	wad6EsBlEr+5Q38nTiiay2y18oTWamwgRZWNV5kaQ36SGqmSRdHeuCXFigZz5JLh60+TVlg1n89
	+QQYvdpSPmFQ9PIeZDDZdSPIazUDeazmrU8RSgF5/ticaZjtKSDyhGvnrlqGzLXRWN8uEn4Snzv
	L4E6W9wLBUVhnhxJLp0eZ0cpK+9yiBPaCuY5UGIwmA1pXQybv3oqfcxSO2WTbRrPq4V6bX1ocL2
	ZO7NJqpTeO6Y/Xe5oxkk1b46VAvM3JhcMuOOORDo2QkvIgR6CgEVofGtIr7yLgTp/cd1B2oDOyw
	UzZTmkBTElV8WEyJ8MINwm3iSnt539HeMMtxS1WM6/p9XkX5bbBCdQVpwnbgGt2LMNx7XwMlVzZ
	ZXRUTh2WQE5YMjai8HS9Q0+qGYMVcthsNbViM7J3KgovV35LiYF9iToytXClILrFk3BPCJr6ex8
	ecLX1t7j93+JJafX57K4KhUZYKBAWwMuRVdVNxYGpQUh8OqsZDeUVwh92lmGifYzt4hO8JZzSTK
	GjpkPEMu8r8SDoz5pVjA/c5STUcyqqwdM1A0DkrVGzHNPABZLLNgDqCUsHQ2N/1HcuKjgj/IorS
	ZDaaPdwrKsSaGjh2WPWU=
X-Received: by 2002:a05:6102:e14:b0:7db:1611:487f with SMTP id ada2fe7eead31-7db48fa0dc7mr329562137.23.1796764139004;
        Tue, 08 Dec 2026 13:08:59 -0800 (PST)
Received: from ripwilburliny3.c.googlers.com (237.250.145.34.bc.googleusercontent.com. [34.145.250.237])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4847de7esm263667137.4.2026.12.08.13.08.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:08:58 -0800 (PST)
From: Steven 'Steve' Kendall <skend@chromium.org>
Date: Tue, 08 Dec 2026 21:08:55 +0000
Subject: [PATCH v3] ALSA: hda/intel-dsp-config: Override Apollo Lake PCI
 class on Gauteng W3S
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-gauteng-audio-class-set-v3-1-b8310e16c75e@chromium.org>
X-B4-Tracking: v=1; b=H4sIAOZxGGsC/4WNwQ6CMBAFf4X0bA27SAVP/ofxUNot1Cg1LTQaw
 r9L8WBiYjxO8t7MxAJ5S4Edsol5ijZY1y9QbDKmOtm3xK1emGGOAgBq3spxoL7lctTWcXWVIfB
 AA8dSmL2olYRix5b33ZOxj9V8Or85jM2F1JB0adHZMDj/XNMR0u5/JQIHThVoYbTAXOqj6ry72
 fG2db5lKRTxo8K8+q3CRWUagQiFlKWBL9U8zy/DCJuHHgEAAA==
X-Change-ID: 20261119-gauteng-audio-class-set-256f769ca134
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Daniel Baluta <daniel.baluta@nxp.com>, 
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 sound-open-firmware@alsa-project.org, linux-pci@vger.kernel.org, 
 Steven 'Steve' Kendall <skend@chromium.org>
X-Mailer: b4 0.15.2

Gauteng Education Dept MODEL-W3S laptops advertise PCI class 0x040300
(HD Audio, no DSP) on the Intel Apollo Lake audio controller
([8086:5a98]) even though the board uses an I2S ES8336 codec with no
analog HDA codec and the firmware otherwise sets up the DSP.
Consequently both snd_intel_dsp_driver_probe() and SOF's
hda_dsp_probe_early() reject the device for DSP use and fall back to
the legacy HDA driver.

Add a shared snd_intel_dsp_check_pci_class() helper in
intel-dsp-config that treats PCI class 0x040300 as 0x040100 on
Gauteng W3S Apollo Lake systems without modifying pci->class, and use
it from both snd_intel_dsp_driver_probe() and hda_dsp_probe_early()
so SOF can claim the device. This fixes internal speaker and
headphone audio output but not jack detection.

This patch and its initial changelog were generated by Google
Gemini during an interactive debugging session given
dmesg, lspci, DMI, and ACPI DSDT dumps from Gauteng W3S and MODEL-W3S
laptops to diagnose why SOF failed to bind. This change was tested
on physical MODEL-W3S hardware.

Signed-off-by: Steven 'Steve' Kendall <skend@chromium.org>
---
Changes in v3:
- Fix Signed-off-by line
- Link to v2: https://patch.msgid.link/20261208-gauteng-audio-class-set-v2-1-fb62213aa5f1@chromium.org

Changes in v2:
- Move the DMI quirk out of drivers/pci/quirks.c into
  sound/hda/core/intel-dsp-config.c. 
- Link to v1: https://patch.msgid.link/20261119-gauteng-audio-class-set-v1-1-e81d6fd620ad@chromium.org
---
 include/sound/intel-dsp-config.h  |  9 ++++++
 sound/hda/core/intel-dsp-config.c | 68 +++++++++++++++++++++++++++++++++------
 sound/soc/sof/intel/hda.c         | 15 ++++-----
 3 files changed, 74 insertions(+), 18 deletions(-)

diff --git a/include/sound/intel-dsp-config.h b/include/sound/intel-dsp-config.h
index 34c975910574..ec584227fd98 100644
--- a/include/sound/intel-dsp-config.h
+++ b/include/sound/intel-dsp-config.h
@@ -8,6 +8,8 @@
 #ifndef __INTEL_DSP_CONFIG_H__
 #define __INTEL_DSP_CONFIG_H__
 
+#include <linux/pci_ids.h>
+
 struct pci_dev;
 
 enum {
@@ -21,11 +23,18 @@ enum {
 
 #if IS_ENABLED(CONFIG_SND_INTEL_DSP_CONFIG)
 
+int snd_intel_dsp_check_pci_class(struct pci_dev *pci);
 int snd_intel_dsp_driver_probe(struct pci_dev *pci);
 int snd_intel_acpi_dsp_driver_probe(struct device *dev, const u8 acpi_hid[ACPI_ID_LEN]);
 
 #else
 
+static inline int snd_intel_dsp_check_pci_class(struct pci_dev *pci)
+{
+	/* Assume DSP is present when CONFIG_SND_INTEL_DSP_CONFIG is disabled */
+	return PCI_CLASS_MULTIMEDIA_AUDIO << 8;
+}
+
 static inline int snd_intel_dsp_driver_probe(struct pci_dev *pci)
 {
 	return SND_INTEL_DSP_DRIVER_ANY;
diff --git a/sound/hda/core/intel-dsp-config.c b/sound/hda/core/intel-dsp-config.c
index f0a44fd111f3..d11fa89c5553 100644
--- a/sound/hda/core/intel-dsp-config.c
+++ b/sound/hda/core/intel-dsp-config.c
@@ -678,9 +678,63 @@ static int snd_intel_dsp_check_soundwire(struct pci_dev *pci)
 }
 #endif
 
+/*
+ * Gauteng Education Dept MODEL-W3S laptops report PCI class 0x040300
+ * (HD Audio, no DSP) on the Apollo Lake audio controller ([8086:5a98])
+ * even though the Audio DSP (BAR 4), NHLT ACPI table, and I2S ESSX8336
+ * codec are enabled and no analog HDA codec is present.
+ */
+static const struct dmi_system_id dsp_pci_class_quirk_table[] = {
+	{
+		.ident = "Gauteng Education Dept W3S",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Gauteng Education Dept"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "W3S"),
+		}
+	},
+	{}
+};
+
+/**
+ * snd_intel_dsp_check_pci_class - Check PCI class for Intel Audio DSP presence
+ * @pci: PCI device
+ *
+ * Return: effective PCI class (0x040100 or 0x040380) if DSP is present,
+ * -ENODEV if PCI class indicates legacy HDA only (0x040300), or
+ * -EINVAL for an unrecognized PCI class.
+ */
+int snd_intel_dsp_check_pci_class(struct pci_dev *pci)
+{
+	u32 class = pci->class;
+
+	if (pci->vendor == PCI_VENDOR_ID_INTEL &&
+	    pci->device == PCI_DEVICE_ID_INTEL_HDA_APL &&
+	    class == 0x040300 &&
+	    dmi_check_system(dsp_pci_class_quirk_table)) {
+		dev_info_once(&pci->dev, FW_BUG "Overriding PCI class 0x040300 -> 0x040100\n");
+		class = 0x040100;
+	}
+
+	/*
+	 * detect DSP by checking class/subclass/prog-id information
+	 * class=04 subclass 03 prog-if 00: no DSP, use legacy driver
+	 * class=04 subclass 01 prog-if 00: DSP is present
+	 *  (and may be required e.g. for DMIC or SSP support)
+	 * class=04 subclass 03 prog-if 80: use DSP or legacy mode
+	 */
+	if (class == 0x040300)
+		return -ENODEV;
+	if (class != 0x040100 && class != 0x040380)
+		return -EINVAL;
+
+	return class;
+}
+EXPORT_SYMBOL_GPL(snd_intel_dsp_check_pci_class);
+
 int snd_intel_dsp_driver_probe(struct pci_dev *pci)
 {
 	const struct config_entry *cfg;
+	int ret;
 
 	/* Intel vendor only */
 	if (pci->vendor != PCI_VENDOR_ID_INTEL)
@@ -703,21 +757,15 @@ int snd_intel_dsp_driver_probe(struct pci_dev *pci)
 	if (dsp_driver > 0 && dsp_driver <= SND_INTEL_DSP_DRIVER_LAST)
 		return dsp_driver;
 
-	/*
-	 * detect DSP by checking class/subclass/prog-id information
-	 * class=04 subclass 03 prog-if 00: no DSP, use legacy driver
-	 * class=04 subclass 01 prog-if 00: DSP is present
-	 *  (and may be required e.g. for DMIC or SSP support)
-	 * class=04 subclass 03 prog-if 80: use DSP or legacy mode
-	 */
-	if (pci->class == 0x040300)
+	ret = snd_intel_dsp_check_pci_class(pci);
+	if (ret == -ENODEV)
 		return SND_INTEL_DSP_DRIVER_LEGACY;
-	if (pci->class != 0x040100 && pci->class != 0x040380) {
+	if (ret < 0) {
 		dev_err(&pci->dev, "Unknown PCI class/subclass/prog-if information (0x%06x) found, selecting HDAudio legacy driver\n", pci->class);
 		return SND_INTEL_DSP_DRIVER_LEGACY;
 	}
 
-	dev_dbg(&pci->dev, "DSP detected with PCI class/subclass/prog-if info 0x%06x\n", pci->class);
+	dev_dbg(&pci->dev, "DSP detected with PCI class/subclass/prog-if info 0x%06x\n", ret);
 
 	/* find the configuration for the specific device */
 	cfg = snd_intel_dsp_find_config(pci, config_table, ARRAY_SIZE(config_table));
diff --git a/sound/soc/sof/intel/hda.c b/sound/soc/sof/intel/hda.c
index 9fc95806697e..42309d632f89 100644
--- a/sound/soc/sof/intel/hda.c
+++ b/sound/soc/sof/intel/hda.c
@@ -760,22 +760,21 @@ int hda_dsp_probe_early(struct snd_sof_dev *sdev)
 
 	if (!sdev->dspless_mode_selected) {
 		/*
-		 * detect DSP by checking class/subclass/prog-id information
-		 * class=04 subclass 03 prog-if 00: no DSP, legacy driver is required
-		 * class=04 subclass 01 prog-if 00: DSP is present
-		 *   (and may be required e.g. for DMIC or SSP support)
-		 * class=04 subclass 03 prog-if 80: either of DSP or legacy mode works
+		 * Detect DSP by checking PCI class/subclass/prog-if
+		 * (see snd_intel_dsp_check_pci_class() for details).
 		 */
-		if (pci->class == 0x040300) {
+		ret = snd_intel_dsp_check_pci_class(pci);
+		if (ret == -ENODEV) {
 			dev_err(sdev->dev, "the DSP is not enabled on this platform, aborting probe\n");
 			return -ENODEV;
-		} else if (pci->class != 0x040100 && pci->class != 0x040380) {
+		}
+		if (ret < 0) {
 			dev_err(sdev->dev, "unknown PCI class/subclass/prog-if 0x%06x found, aborting probe\n",
 				pci->class);
 			return -ENODEV;
 		}
 		dev_info_once(sdev->dev, "DSP detected with PCI class/subclass/prog-if 0x%06x\n",
-			      pci->class);
+			      ret);
 	}
 
 	chip = get_chip_info(sdev->pdata);

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261119-gauteng-audio-class-set-256f769ca134

Best regards,
--  
Steven 'Steve' Kendall <skend@chromium.org>

