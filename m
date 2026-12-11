Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024392;
	b=D35eGHfO9lIbjH2VAyF8TpzxTwQn11S1Trwo3YeeJiWvOQPEYwzHvzY/NvdSIjo4Q31Z
	 C7inBTXTaYAgI00sx6hSybWG5DYb+8UPwdj3dTIrJW5jXKKdfgCAw+MYpiYsebZT58Piz
	 1pjmFYB7j1Un5Zi5HxXIi17Bj+WSSWQuNRShXFeIJBAu1CF6XG4Z3b8qx6i7N/XkYElaj
	 1xv1Jh3mpeZVTVSWUGDzYSbZOpSxnzGPR4cWKzfQc/b09/TttK1HScmMCRiBBnJAfz901
	 Pmk/cm7cKSGWZxFs4SWs2SnLIzwSkqB+ipGJaSbWhI6xpI7cGMZzc7svaphwrdlHshg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024392;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hg/Ii7/qpR+2D5w4v8S9MYd0XQMHu2zSR+4IVfxR6zE=;
	b=ht4Bku0Em2y9iGx1gTYiz5zsvNFWIg26gvwKD56XBQUd9O7W8KIKnPkwq/AsE4KuMbSP
	 6zKIu40CC3Aht2r/32bHPSfoaLXWViWzHMS7AeqCjOIRmDGGNz78plyeh3AjUWPmOZK8q
	 sp/LqMq5q3imcnxE7YfK55+sY9hgWHuy1+Rde7D5RQXdt6R73cb8j3gj8tkHBMlImcZlD
	 6wKHFPrSl7gpBWwV1F/ZTygpLfRRkzMsRHBfmAymTtgyjmrEB/2p93jgWswFVJA/Wxk/O
	 KN602kFox4xflW7sg+4HjuBrZiJjh7zSmWPuXsE9IvHAeGdsDU0DKzNLh/ct1xmuvXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EL/T5owZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C63B606A334;
	Fri, 11 Dec 2026 21:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EL/T5owZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 288FA1F01564;
	Fri, 11 Dec 2026 21:26:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024392;
	bh=hg/Ii7/qpR+2D5w4v8S9MYd0XQMHu2zSR+4IVfxR6zE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EL/T5owZ+ELpsb30MI6CdFXnzUkOMOTr0MKQ7TMsQWLo4kEZeO7a6HnEv8Iegl5bx
	 Wj+wruk4MgVCpRzjcv7LGr7VDUUCTvsJluEzRBRBTTx07gxADjbfVfxUpKCeOVE/IK
	 bklvbYOJ1DdPo2AmArVSTCzmD+Itind5ROP6Ga1wuvZnzoNARDAZPkBjMbB+qjIID0
	 e4xqWd+zDCBd+Gwodtz+sZPU8E4Uvp6dRopITr63MmsCLwiQt3oAbK2nuwGMLnzrlE
	 DiVNhMgwoQW8kTSJ6LppJ2MiS81f5LVLEe4W1jmH+FwEP8G6HNBMMZ/0b8czwkpSW9
	 55fTEFDDZDsXg==
Message-ID: <sashiko-outbox-264623@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] ALSA: hda/intel-dsp-config: Override Apollo Lake PCI
 class on Gauteng W3S
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3RldmVuICdTdGV2ZScgS2VuZGFsbA==?= <skend@chromium.org>
Cc: linux-sound@vger.kernel.org, linux-pci@vger.kernel.org
In-Reply-To: <20261211-gauteng-audio-class-set-v4-1-78a9689150c4@chromium.org>
References: <20261211-gauteng-audio-class-set-v4-1-78a9689150c4@chromium.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 21:26:31 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: hda: snd_intel_dsp_driver_probe() breaks disabled-DSP
  fallback
- [Medium] ASoC: SOF: Intel: missing ppcap check in
  hda_dsp_probe_early() for 0x040300
- [Low] ALSA: hda: snd_intel_dsp_driver_probe() probes NHLT on 0x040300
  devices
--

commit 49d036621612fb8c4e0771925caffef9cf0c7198
Author: Steven 'Steve' Kendall <skend@chromium.org>

ALSA: hda/intel-dsp-config: Override Apollo Lake PCI class on Gauteng W3S

This commit moves the config_table[] lookup ahead of the PCI class check
in snd_intel_dsp_driver_probe() so DMI-matched entries bypass the class
check, and adds a Gauteng W3S Apollo Lake ES8336 entry.  In SOF's
hda_dsp_probe_early(), it allows PCI class 0x040300 to proceed when
HDA_DSP_BAR is present.

> diff --git a/sound/hda/core/intel-dsp-config.c b/sound/hda/core/intel-dsp=
-config.c
> index f0a44fd111f3b..de0e76d8c3b39 100644
> --- a/sound/hda/core/intel-dsp-config.c
> +++ b/sound/hda/core/intel-dsp-config.c

[ ... ]

> @@ -703,6 +718,11 @@ int snd_intel_dsp_driver_probe(struct pci_dev *pci)
>  	if (dsp_driver > 0 && dsp_driver <=3D SND_INTEL_DSP_DRIVER_LAST)
>  		return dsp_driver;
> =20
> +	/* find the configuration for the specific device */
> +	cfg =3D snd_intel_dsp_find_config(pci, config_table, ARRAY_SIZE(config_=
table));

[Severity: Low]
Can calling snd_intel_dsp_find_config() before the pci->class =3D=3D 0x0403=
00
check trigger unnecessary NHLT lookups and spurious warnings on systems
with the DSP disabled?

On a non-DMI system with pci->class =3D=3D 0x040300 whose DSDT exposes an
unused ES83x6 HID, snd_intel_dsp_find_config() calls intel_nhlt_init()
and logs "NHLT table not found" warnings on every driver probe, even
though the match is discarded and legacy HD-Audio is selected.

> +	if (cfg && cfg->dmi_table)
> +		goto found;

[Severity: Medium]
Does bypassing the PCI class check for all dmi_table entries break
legacy HD-Audio fallback when the DSP is disabled in BIOS?

Pre-existing dmi_table entries (such as the vendor-only AAEON entries
and Google Chromebooks) now jump to found even when pci->class is
0x040300 with BAR 4 absent, returning SND_INTEL_DSP_DRIVER_SOF or
SND_INTEL_DSP_DRIVER_SST.

Legacy azx_probe() then aborts with -ENODEV, while SOF's
hda_dsp_probe_early() also aborts with -ENODEV (and AVS's
avs_pci_probe() fails with -ENXIO) due to the missing BAR 4, leaving no
audio driver bound.

Restricting the class 0x040300 bypass to an explicit entry flag and
checking pci_resource_len(pci, 4) would keep driver selection consistent
with hda_dsp_probe_early().

[ ... ]

> diff --git a/sound/soc/sof/intel/hda.c b/sound/soc/sof/intel/hda.c
> index 9fc95806697e1..fc537194f4eb8 100644
> --- a/sound/soc/sof/intel/hda.c
> +++ b/sound/soc/sof/intel/hda.c
> @@ -766,9 +766,11 @@ int hda_dsp_probe_early(struct snd_sof_dev *sdev)
>  		 *   (and may be required e.g. for DMIC or SSP support)
>  		 * class=3D04 subclass 03 prog-if 80: either of DSP or legacy mode wor=
ks
>  		 */
> -		if (pci->class =3D=3D 0x040300) {
> +		if (pci->class =3D=3D 0x040300 && !pci_resource_len(pci, HDA_DSP_BAR))=
 {
>  			dev_err(sdev->dev, "the DSP is not enabled on this platform, aborting=
 probe\n");
>  			return -ENODEV;
> +		} else if (pci->class =3D=3D 0x040300) {
> +			dev_warn(sdev->dev, FW_BUG "DSP BAR present despite PCI class 0x04030=
0\n");

[Severity: Medium]
Can allowing pci->class =3D=3D 0x040300 based solely on HDA_DSP_BAR lead to
a NULL pointer dereference of sdev->bar[HDA_DSP_PP_BAR] in
hda_dsp_probe()?

If a 0x040300 device has a mappable BAR 4 but lacks SOF_HDA_PP_CAP_ID
in BAR 0, hda_init() -> hda_dsp_ctrl_get_caps() returns 0 with
sdev->bar[HDA_DSP_PP_BAR] left NULL.

hda_dsp_probe() then unconditionally calls hda_dsp_ctrl_ppcap_enable()
when !sdev->dspless_mode_selected, performing MMIO against NULL +
SOF_HDA_REG_PP_PPCTL and oopsing during probe.

Checking that sdev->bar[HDA_DSP_PP_BAR] is non-NULL after hda_init()
when !sdev->dspless_mode_selected would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-gauteng-au=
dio-class-set-v4-1-78a9689150c4@chromium.org?part=3D1
