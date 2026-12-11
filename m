Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023486;
	b=KkMhZ4ZRDa7hf4DTtBGMO3GeA+SMe3j/DB4KN6C4Cmk1rbfXMipli/wJ8qKy2uHPGQ9n
	 NijrtXeG3sQlV6eTFC5DAJFaAVtGBpZVyTPutyKaveat1IajCDOoEAtHdNvxrAsFX2b8z
	 GIRwnC9J1LsBuQL1NjaMcnPyrSLwmR1PH+JPlqbRTzRXsmGFqsvciymlOC+vCtnlqJnhO
	 iiD3eY3hj4PDV/JhCgtXq+jAey9aWzR8YpYzzPUJ3gTdwmiXtsC44rKy0HEKW0wxSXrqx
	 +G+m6Z1jk/Hri5srlQX8+RVAuBPdqLrG/NOLKx9KbH7xzI0bvfIt/yjs2OWLXN73uIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=KLq9CM6LKMcVo3klLbXBJeaIz9GPRgGOIX/5uLdKXmE=;
	b=AjCGE1Fgzu9K1sVqm5NYDTTP6Dd+3zB3YF0I/IS9nH3vtFhw9hVejgNl/SxZZmmL6vib
	 jM1KcFo58SAZCB7VJ5aVDyLT5tNQzYEHvlYCHxr1YJ1u1B3x8+mX8BIBkT0FEND2SPjhF
	 7mkJSk+J1IjwNjqdG23xjSV9eraZ8z6mx1DVStb5GdQonCrg83D7q8RP0zDvE+Kxa1Bny
	 uYYpnjCA2x2q8jnBigx+sKMF0eH1bbmubIhKf0x1FZJn94DaFTcM68shSMB3cukT4Zo14
	 pqtc7QEMgtQCVxy4LluPGncI0VnYs4jsdx4fyY16atC0ldB+5AENHoQJf2zrWLJI+LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="RZP/HhW5";
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3024606A325
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 21:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3024606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=RZP/HhW5
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7cc603a168fso253892137.3
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 13:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797023485; x=1797628285; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KLq9CM6LKMcVo3klLbXBJeaIz9GPRgGOIX/5uLdKXmE=;
        b=RZP/HhW5A3f11ViI+zFsAfYW0pNiSHeZdlzlPxaXkr0PxiSgIAODVWn+kuhbPknYCO
         tlSv7w1F5gq2JJLD++EmKDRakyn3rTgTi4DEPkLhxXMRnrk2/fvbjjpmgGr+T6YLXwjM
         1wtFe5hHcHTBuCUcx1s8Tlv4h2pDUzJPozfvk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023485; x=1797628285;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KLq9CM6LKMcVo3klLbXBJeaIz9GPRgGOIX/5uLdKXmE=;
        b=EPIQCRJOblX8RgxmtcijAQjzl90duowq2+LtG7HsDW2JfavFfpDbEI348kn0EqpwO+
         5tPdeeJwWF/USPxq61YLMu+16V3f7XSAAsrBfXd4bJ72Bt+y40hBjUYRfykxju+CeqmD
         yxT6c0IxiI3UK80odgFFL6X92MQEIJwrRDjWP271T9SGkf2l3PKoRXbHFQJ1EF5A1Jva
         2jNHOQT0PhZnDGykaz5LSzu9LlidRp9q00crS/8VxtAYHOE0dovKMXICloFFkIqocalH
         jv3smMdGQfFxZQtsQ6og1VsYxB6fLJLub4HgvLEwtwZo0oUCNoCxpE6s0qOqcQqcISof
         Kj6g==
X-Forwarded-Encrypted: i=1; AL+hErFzU04937xHNdiY92VBpmNzTNYwo118mctk3xyHA0PSUR6gE6kAZeTjQj4ZFMV/Wodp54/Vmcm21/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQLw6Wg8080r4yA4EZk8+nzQGaFAa7arN+cn77P8siye6eVuGU
	INMdBEhXni1+ZSLd90ae+wogUCllGtbWwlRWtv4sEDHfiLaKBAmJ+Q7dzFod3mnwU+OQdgXnAI6
	aP6ZPkA==
X-Gm-Gg: AZFdTZcimizgTABTZGWygRMRk9M8mrwCGgi4HbXJfhlaJsXdvxs393v+87KrT2ubaWS
	hS7aS8E2ByZU3RbxmM1oL5wbttri8iJc3rxXg2yRiOJs4QM1UDMyUizrAPGTQ5DgvhQ81FQtJXz
	DDeFhQiMr7HVkUIbwfupB16cA+s6HNIxgGMTjcVJjUNbk4WqzHrHsvaGfl8LXkcV3aq7WViOnHx
	r86n3lpflUvTUDKRWU9MFhkqBktfN9GKvOH54Iktnw0vGSGLzPgRG+BI9PJLwMOtFLuinOzdEep
	NTmMCCGOmmc6aFm8BQp4+Yq8luaZx+mq9UtYdAEGBwrBDmnFLg39g4+KRK0dN5rmrRQ2YNaE6mg
	UbDXvEpUx5zsyfUAYfiOwvzOnm7b29biwS8ZIGe15VwwOmJZ1ZQ5AjfOQwX5RG1e83mgMrnwrCg
	v1Jr3dnwSnPd5lPzureFvFoXcwLxi6N94heqiTJremhOHNwxXiVZeEQeHsov4OmLWj8T6Y1v3jp
	qEzHYg6tZ+KzSkJc/hmQRVCQzcIh0jVNUi12QSkS1EkZrh6lJ8zxHb/xtikmq2286FA42/hZTjg
	yaKJBAYKVLy1ivKT4VvcM5pNETI/WGZ073mreI1hgmZaxFiyK6S2xu5TcUNVzciSDALJ18EzWz0
	HLxvOrcxhhQ+mAnQN3cw=
X-Received: by 2002:a05:6102:a4f:b0:7c2:635a:4f4b with SMTP id ada2fe7eead31-7db732f6a6bmr3165076137.29.1797023484655;
        Fri, 11 Dec 2026 13:11:24 -0800 (PST)
Received: from ripwilburliny3.c.googlers.com (237.250.145.34.bc.googleusercontent.com. [34.145.250.237])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72a4f2f7sm1451177137.2.2026.12.11.13.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:11:23 -0800 (PST)
From: Steven 'Steve' Kendall <skend@chromium.org>
Date: Fri, 11 Dec 2026 21:11:09 +0000
Subject: [PATCH v4] ALSA: hda/intel-dsp-config: Override Apollo Lake PCI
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
Message-Id: <20261211-gauteng-audio-class-set-v4-1-78a9689150c4@chromium.org>
X-B4-Tracking: v=1; b=H4sIAOxmHGsC/43NQQ6CMBQE0KuYrq3h/0pBV97DuCjtL9QoNS0Qj
 eHuFlyYGI0uJ5l5c2eRgqPItos7CzS46Hybwnq5YLpRbU3cmZQZZigBYMNr1XfU1lz1xnmuTyp
 GHqnjmEtbyI1WINYsrS+BrLvO8v7wzLGvjqS7iZsajYudD7f5eoCp9/tlAA6cSjDSGomZMjvdB
 H92/XnlQ82mowFfFGbldwoTZSuJCEKp3MIHSvxJiURVpYCMQOoipzdqHMcHgYWj6GkBAAA=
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

Look up config_table[] before checking pci->class in
snd_intel_dsp_driver_probe() and bypass the PCI class check when an
entry matches via dmi_table, then add a Gauteng W3S Apollo Lake
ES8336 DMI entry selecting SOF. In SOF's hda_dsp_probe_early(), only
abort on PCI class 0x040300 when HDA_DSP_BAR (BAR 4) is absent.
This fixes internal speaker and headphone audio output but not jack
detection.

This patch and its initial changelog were generated by Google
Gemini during an interactive debugging session given
dmesg, lspci, DMI, and ACPI DSDT dumps from Gauteng W3S and MODEL-W3S
laptops to diagnose why SOF failed to bind. This change was tested
on physical MODEL-W3S hardware.

Signed-off-by: Steven 'Steve' Kendall <skend@chromium.org>
---
Changes in v4:
- Now based on the logic suggested by Takashi in response to v3
- Link to v3: https://patch.msgid.link/20261208-gauteng-audio-class-set-v3-1-b8310e16c75e@chromium.org

Changes in v3:
- Fix Signed-off-by line
- Link to v2: https://patch.msgid.link/20261208-gauteng-audio-class-set-v2-1-fb62213aa5f1@chromium.org

Changes in v2:
- Move the DMI quirk out of drivers/pci/quirks.c into
  sound/hda/core/intel-dsp-config.c. 
- Link to v1: https://patch.msgid.link/20261119-gauteng-audio-class-set-v1-1-e81d6fd620ad@chromium.org
---
 sound/hda/core/intel-dsp-config.c | 23 +++++++++++++++++++++--
 sound/soc/sof/intel/hda.c         |  4 +++-
 2 files changed, 24 insertions(+), 3 deletions(-)

diff --git a/sound/hda/core/intel-dsp-config.c b/sound/hda/core/intel-dsp-config.c
index f0a44fd111f3..de0e76d8c3b3 100644
--- a/sound/hda/core/intel-dsp-config.c
+++ b/sound/hda/core/intel-dsp-config.c
@@ -139,6 +139,21 @@ static const struct config_entry config_table[] = {
 			{}
 		}
 	},
+	{
+		.flags = FLAG_SOF,
+		.device = PCI_DEVICE_ID_INTEL_HDA_APL,
+		.dmi_table = (const struct dmi_system_id []) {
+			{
+				.ident = "Gauteng Education Dept W3S",
+				.matches = {
+					DMI_MATCH(DMI_SYS_VENDOR, "Gauteng Education Dept"),
+					DMI_MATCH(DMI_PRODUCT_NAME, "W3S"),
+				}
+			},
+			{}
+		},
+		.codec_hid = &essx_83x6,
+	},
 	{
 		.flags = FLAG_SOF,
 		.device = PCI_DEVICE_ID_INTEL_HDA_APL,
@@ -703,6 +718,11 @@ int snd_intel_dsp_driver_probe(struct pci_dev *pci)
 	if (dsp_driver > 0 && dsp_driver <= SND_INTEL_DSP_DRIVER_LAST)
 		return dsp_driver;
 
+	/* find the configuration for the specific device */
+	cfg = snd_intel_dsp_find_config(pci, config_table, ARRAY_SIZE(config_table));
+	if (cfg && cfg->dmi_table)
+		goto found;
+
 	/*
 	 * detect DSP by checking class/subclass/prog-id information
 	 * class=04 subclass 03 prog-if 00: no DSP, use legacy driver
@@ -719,12 +739,11 @@ int snd_intel_dsp_driver_probe(struct pci_dev *pci)
 
 	dev_dbg(&pci->dev, "DSP detected with PCI class/subclass/prog-if info 0x%06x\n", pci->class);
 
-	/* find the configuration for the specific device */
-	cfg = snd_intel_dsp_find_config(pci, config_table, ARRAY_SIZE(config_table));
 	if (!cfg)
 		return IS_ENABLED(CONFIG_SND_HDA_INTEL) ?
 			SND_INTEL_DSP_DRIVER_LEGACY : SND_INTEL_DSP_DRIVER_ANY;
 
+found:
 	if (cfg->flags & FLAG_SOF) {
 		if (cfg->flags & FLAG_SOF_ONLY_IF_SOUNDWIRE &&
 		    snd_intel_dsp_check_soundwire(pci) > 0) {
diff --git a/sound/soc/sof/intel/hda.c b/sound/soc/sof/intel/hda.c
index 9fc95806697e..fc537194f4eb 100644
--- a/sound/soc/sof/intel/hda.c
+++ b/sound/soc/sof/intel/hda.c
@@ -766,9 +766,11 @@ int hda_dsp_probe_early(struct snd_sof_dev *sdev)
 		 *   (and may be required e.g. for DMIC or SSP support)
 		 * class=04 subclass 03 prog-if 80: either of DSP or legacy mode works
 		 */
-		if (pci->class == 0x040300) {
+		if (pci->class == 0x040300 && !pci_resource_len(pci, HDA_DSP_BAR)) {
 			dev_err(sdev->dev, "the DSP is not enabled on this platform, aborting probe\n");
 			return -ENODEV;
+		} else if (pci->class == 0x040300) {
+			dev_warn(sdev->dev, FW_BUG "DSP BAR present despite PCI class 0x040300\n");
 		} else if (pci->class != 0x040100 && pci->class != 0x040380) {
 			dev_err(sdev->dev, "unknown PCI class/subclass/prog-if 0x%06x found, aborting probe\n",
 				pci->class);

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261119-gauteng-audio-class-set-256f769ca134

Best regards,
--  
Steven 'Steve' Kendall <skend@chromium.org>

