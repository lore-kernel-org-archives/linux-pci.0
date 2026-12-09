Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796849917;
	b=HFomnah01pbvwgC8q4m7oZrSB/dZR1w5Y55EFwZ6vdaHI3PFLNxPAm8bwiRPgKws9/fA
	 0zjCOEoxrVpdDr3sPJIcCfecKu1ORqtNfS+Ky0cnnvuymLGov/QHRHhTxX2+o+X8Wq4Bu
	 +2R131LtzWyFFzyXTi4tWDsb0KT/d922iI6QMHrp+uzc3eg8EaPn6Rpih8setsVRNZvob
	 vRoylE6+tm0uANb8QgGASrg2Sy4MqVwKmTccMhepFvi+kPwr9gXb9cZpKyZC7MAXlQlNW
	 mpd4LI8Dl3rArLf9sROoq0S7XEqKJZUvPYkewlM+HINT2ItqhPcX+NClu/asOSCPEAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xbPb9wPrPsfJVgl8aqodW9asjf5LXytmoLdKarGelJk=;
	b=V+elBaHXXiQ1JmFJ0Mhq/v5nyyCOf2YeY6l+4JvaKqJPFompXmYk3pl97qqrF50mvNiZ
	 xNpNZ/kpw/2qxyG61D2S3TSAIUhPzbvRxh3WbrkybEA8TgXjhnraK05WhVa7n0Wuc7ow2
	 dp5P+H/huxIVikcnCr32gweI99I8zIKXhhjjETSLbt2dnHMAOPsPGG/ez8nLnk8i+Ih7t
	 tmYBvS/bbWo/De/o4jkCtZe2JGDu4RPzJEpHsgkh3F8+jTfVgZ9ovAAIDNqNTVI8/7jTZ
	 H2VSCeOoLyCHNVbEen8ngMl07dfKpNRoOz5lYffuqKz+j8JRu6lI8JgifO1e4102x8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GtL9bEoo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544D9606A323
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 20:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 544D9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GtL9bEoo
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f04e3bf46dso12247275ad.2
        for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 12:58:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796849916; cv=none;
        d=google.com; s=arc-20260327;
        b=Y6O46OAVd1vXkp07bNDW3nLQnL+nMRaUkk3yyImVZlz1i2ANQNk4HXN2VzEWeiNFwj
         oWWtmFsGB6lnX+stIc6rZX7uNV2ZYktEh4MSWXfbqvZ7pkovtg0lF14swq7Dxq2lVyyv
         HR56n69XEJeFUJM6/5V1DjoHoFu+4cpwVlTNJenotppTMNglZH85p3DaA2xi42RTyFaM
         uijarA2q+GftZNI5pSm5DJDvH503ypiSD7DdjJyQ2l1sEcgsfjqf6WV29xVNcMOtIWp2
         IRASt9F99m4zypKRCc+2H2x6WpGBc7g8ikRN2TfoX6yZtr8W7ciba3RZpNPYRCF12dIn
         jGIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xbPb9wPrPsfJVgl8aqodW9asjf5LXytmoLdKarGelJk=;
        fh=P/NZknBurZ/FjddrcE1e4Fgzpotg2GvBtsLsiSU8Hjc=;
        b=NATX1qVUoQkcmTdBF6+gX9CWfOf8ulehnk34IE9bqCIl3NpaZ1eaGr42bty/NwqC0a
         8zDJlWd55om/v9wFaY7L/70KyYw/+FjBx45z5RYWKJbbgu3caphrcB/KzWF18h7jh0g3
         0fz/JewmzrIY30B2qoa4Sxn+EFFiBwCzoEpDX6Q9ou5zn3IUJDooGDKJcp9/EXQ9kaMM
         H9UMrwhBtJvbi69v+nF6rhMAaf9eMssMC8y05s5E6RLEOZhj7wbZ8shvCAooNx/TsL//
         VY6WLVreKz/qvj7js9Oc4ikDxDqoOMUppXZd62uXJNJ55cBa3yUfQQipauhCnNud1dKx
         3lJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796849916; x=1797454716; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xbPb9wPrPsfJVgl8aqodW9asjf5LXytmoLdKarGelJk=;
        b=GtL9bEoouKFAJZkOX777CLAZ1eiFf1w14f0IpSQEhhTcpPKm7FPrfVH90QVxDBNKwt
         GLgsBhN8wBd9I7e0bM1iKCEHnYeApvT1gQB5pWwmew1hrTlKYxsbGkp4wa3D2ABU2QVc
         QOlDHELfzu05Tq13eHp+GmNo+Jt3wHR5hzDF4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849916; x=1797454716;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xbPb9wPrPsfJVgl8aqodW9asjf5LXytmoLdKarGelJk=;
        b=ekrM7uK4ln+lLK0J1FsB4Xw+WS5FuJX6BblCEOKJBlUSCcYsSUGHArJ/iK7V/yvyFl
         p3tdHpO8JAmCfGAX6vRPomxTYfOp4FuP20l+9ncQLrsLGzBRpHUgj0fheCq26qGduZxp
         z6sXmXTTujaZrabi6LkBDGfd7yvDDhV+Oy+Zwb95dvOzdXeoqX7Y2l7yerr4jUfHu3Ql
         5taPQNxpBLz4epvWTpl9yP3uB2r/MqgH7NL08c2J4MaVbauPKA1q3So32ua/4uw+5SxO
         +M0qYBE6WAI4qE7VB4McYge4gV3vfKoFqEGqO/ivHHRM+1XFuJnN4urUoLHvB+zB1kbG
         a+LA==
X-Forwarded-Encrypted: i=1; AL+hErFa37vzko1eI3soDd+bYHeeZ5kxLCYuEUhRk+LoxhGNHmRRJg2HvqwEv6IPDHwLEsj2JQ3GexK5gME=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrv2vh/1WamKN3dFpFwJ9nCGgZc8Be+39eKHykTMsIZO3chF4Q
	WckWjk3Y+XUpOp83fZ+bzYe7jfg+IrpINj6Jo0tyFHcogDxCnFP7forGGsIjEByE2nhoeObGOQD
	QyHCe+JOiWOg+a6nVz/Q8q18aiJxYI7tJu9C0b8/y
X-Gm-Gg: AZFdTZdcCJenxzm7HXffvJsYYJ+HLeTtB6y/Ef9K3izl6/1C1MIwpcVn42Hqtsfuw61
	Tn+crFVi2hWEXqpQ+h2QoG7hxA98FDFRON5zBPkJ+KMm8zjh2T04/bIWwEftPUl5XC4H2JOK/Mc
	H6dE+A6ib2J4f6XN/ki0GE/MOs1JwjVLF8UGU4A/Z8P0loWbMYvwJsDYVLjFtOMJsSagzHdUoYx
	b0uNbHPZxGBWyKyLJSSGm0eSv/H/MONbwOru3HfDuEQkO8G9HG7U50lv2zoZ8AIYrX2cOGM5Mec
	puSx4Ce/Pabzw+K/49rzWB6WLWUg8eM1CKQzTP20MivAvNtLCk4BqLQYxLY7+WhgU9e2uGEZYBn
	7lyGQEDoMewCCHagqcnsM0XimmOMskUkoIrmuYw==
X-Received: by 2002:a17:902:e884:b0:2ed:2856:6442 with SMTP id
 d9443c01a7336-2f42c41c40emr42769235ad.28.1796849916410; Wed, 09 Dec 2026
 12:58:36 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-gauteng-audio-class-set-v3-1-b8310e16c75e@chromium.org> <87y09yc1nb.wl-tiwai@suse.de>
In-Reply-To: <87y09yc1nb.wl-tiwai@suse.de>
From: Steven Kendall <skend@chromium.org>
Date: Wed, 9 Dec 2026 15:58:19 -0500
X-Gm-Features: Aa3M54rGXoA4_C9QWYSAjKRlFlPY_ytURmOWkKYiiykrAeoE7ECTMQQhea-9S_0
Message-ID: <CAB1bpFC7zYpLEazddSqzT+7y2kHu8aKqAONajqGscwyNxfTimw@mail.gmail.com>
Subject: Re: [PATCH v3] ALSA: hda/intel-dsp-config: Override Apollo Lake PCI
 class on Gauteng W3S
To: Takashi Iwai <tiwai@suse.de>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
	Bard Liao <yung-chuan.liao@linux.intel.com>, Daniel Baluta <daniel.baluta@nxp.com>, 
	Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>, Mark Brown <broonie@kernel.org>, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	sound-open-firmware@alsa-project.org, linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the feedback. In version 1 I had this implemented as a PCI
quirk (I believe as you describe), but I received feedback that it
should be moved here. I'm open to implementing it in either location.

On Wed, Dec 9, 2026 at 3:13=E2=80=AFAM Takashi Iwai <tiwai@suse.de> wrote:
>
> On Tue, 08 Dec 2026 22:08:55 +0100,
> Steven 'Steve' Kendall wrote:
> >
> > Gauteng Education Dept MODEL-W3S laptops advertise PCI class 0x040300
> > (HD Audio, no DSP) on the Intel Apollo Lake audio controller
> > ([8086:5a98]) even though the board uses an I2S ES8336 codec with no
> > analog HDA codec and the firmware otherwise sets up the DSP.
> > Consequently both snd_intel_dsp_driver_probe() and SOF's
> > hda_dsp_probe_early() reject the device for DSP use and fall back to
> > the legacy HDA driver.
> >
> > Add a shared snd_intel_dsp_check_pci_class() helper in
> > intel-dsp-config that treats PCI class 0x040300 as 0x040100 on
> > Gauteng W3S Apollo Lake systems without modifying pci->class, and use
> > it from both snd_intel_dsp_driver_probe() and hda_dsp_probe_early()
> > so SOF can claim the device. This fixes internal speaker and
> > headphone audio output but not jack detection.
> >
> > This patch and its initial changelog were generated by Google
> > Gemini during an interactive debugging session given
> > dmesg, lspci, DMI, and ACPI DSDT dumps from Gauteng W3S and MODEL-W3S
> > laptops to diagnose why SOF failed to bind. This change was tested
> > on physical MODEL-W3S hardware.
> >
> > Signed-off-by: Steven 'Steve' Kendall <skend@chromium.org>
>
> Hmm, isn't this better done in the PCI core quirk, instead?
> It's basically a correction of a wrongly reported PCI class.
>
>
> thanks,
>
> Takashi
>
>
> > ---
> > Changes in v3:
> > - Fix Signed-off-by line
> > - Link to v2: https://patch.msgid.link/20261208-gauteng-audio-class-set=
-v2-1-fb62213aa5f1@chromium.org
> >
> > Changes in v2:
> > - Move the DMI quirk out of drivers/pci/quirks.c into
> >   sound/hda/core/intel-dsp-config.c.
> > - Link to v1: https://patch.msgid.link/20261119-gauteng-audio-class-set=
-v1-1-e81d6fd620ad@chromium.org
> > ---
> >  include/sound/intel-dsp-config.h  |  9 ++++++
> >  sound/hda/core/intel-dsp-config.c | 68 +++++++++++++++++++++++++++++++=
++------
> >  sound/soc/sof/intel/hda.c         | 15 ++++-----
> >  3 files changed, 74 insertions(+), 18 deletions(-)
> >
> > diff --git a/include/sound/intel-dsp-config.h b/include/sound/intel-dsp=
-config.h
> > index 34c975910574..ec584227fd98 100644
> > --- a/include/sound/intel-dsp-config.h
> > +++ b/include/sound/intel-dsp-config.h
> > @@ -8,6 +8,8 @@
> >  #ifndef __INTEL_DSP_CONFIG_H__
> >  #define __INTEL_DSP_CONFIG_H__
> >
> > +#include <linux/pci_ids.h>
> > +
> >  struct pci_dev;
> >
> >  enum {
> > @@ -21,11 +23,18 @@ enum {
> >
> >  #if IS_ENABLED(CONFIG_SND_INTEL_DSP_CONFIG)
> >
> > +int snd_intel_dsp_check_pci_class(struct pci_dev *pci);
> >  int snd_intel_dsp_driver_probe(struct pci_dev *pci);
> >  int snd_intel_acpi_dsp_driver_probe(struct device *dev, const u8 acpi_=
hid[ACPI_ID_LEN]);
> >
> >  #else
> >
> > +static inline int snd_intel_dsp_check_pci_class(struct pci_dev *pci)
> > +{
> > +     /* Assume DSP is present when CONFIG_SND_INTEL_DSP_CONFIG is disa=
bled */
> > +     return PCI_CLASS_MULTIMEDIA_AUDIO << 8;
> > +}
> > +
> >  static inline int snd_intel_dsp_driver_probe(struct pci_dev *pci)
> >  {
> >       return SND_INTEL_DSP_DRIVER_ANY;
> > diff --git a/sound/hda/core/intel-dsp-config.c b/sound/hda/core/intel-d=
sp-config.c
> > index f0a44fd111f3..d11fa89c5553 100644
> > --- a/sound/hda/core/intel-dsp-config.c
> > +++ b/sound/hda/core/intel-dsp-config.c
> > @@ -678,9 +678,63 @@ static int snd_intel_dsp_check_soundwire(struct pc=
i_dev *pci)
> >  }
> >  #endif
> >
> > +/*
> > + * Gauteng Education Dept MODEL-W3S laptops report PCI class 0x040300
> > + * (HD Audio, no DSP) on the Apollo Lake audio controller ([8086:5a98]=
)
> > + * even though the Audio DSP (BAR 4), NHLT ACPI table, and I2S ESSX833=
6
> > + * codec are enabled and no analog HDA codec is present.
> > + */
> > +static const struct dmi_system_id dsp_pci_class_quirk_table[] =3D {
> > +     {
> > +             .ident =3D "Gauteng Education Dept W3S",
> > +             .matches =3D {
> > +                     DMI_MATCH(DMI_SYS_VENDOR, "Gauteng Education Dept=
"),
> > +                     DMI_MATCH(DMI_PRODUCT_NAME, "W3S"),
> > +             }
> > +     },
> > +     {}
> > +};
> > +
> > +/**
> > + * snd_intel_dsp_check_pci_class - Check PCI class for Intel Audio DSP=
 presence
> > + * @pci: PCI device
> > + *
> > + * Return: effective PCI class (0x040100 or 0x040380) if DSP is presen=
t,
> > + * -ENODEV if PCI class indicates legacy HDA only (0x040300), or
> > + * -EINVAL for an unrecognized PCI class.
> > + */
> > +int snd_intel_dsp_check_pci_class(struct pci_dev *pci)
> > +{
> > +     u32 class =3D pci->class;
> > +
> > +     if (pci->vendor =3D=3D PCI_VENDOR_ID_INTEL &&
> > +         pci->device =3D=3D PCI_DEVICE_ID_INTEL_HDA_APL &&
> > +         class =3D=3D 0x040300 &&
> > +         dmi_check_system(dsp_pci_class_quirk_table)) {
> > +             dev_info_once(&pci->dev, FW_BUG "Overriding PCI class 0x0=
40300 -> 0x040100\n");
> > +             class =3D 0x040100;
> > +     }
> > +
> > +     /*
> > +      * detect DSP by checking class/subclass/prog-id information
> > +      * class=3D04 subclass 03 prog-if 00: no DSP, use legacy driver
> > +      * class=3D04 subclass 01 prog-if 00: DSP is present
> > +      *  (and may be required e.g. for DMIC or SSP support)
> > +      * class=3D04 subclass 03 prog-if 80: use DSP or legacy mode
> > +      */
> > +     if (class =3D=3D 0x040300)
> > +             return -ENODEV;
> > +     if (class !=3D 0x040100 && class !=3D 0x040380)
> > +             return -EINVAL;
> > +
> > +     return class;
> > +}
> > +EXPORT_SYMBOL_GPL(snd_intel_dsp_check_pci_class);
> > +
> >  int snd_intel_dsp_driver_probe(struct pci_dev *pci)
> >  {
> >       const struct config_entry *cfg;
> > +     int ret;
> >
> >       /* Intel vendor only */
> >       if (pci->vendor !=3D PCI_VENDOR_ID_INTEL)
> > @@ -703,21 +757,15 @@ int snd_intel_dsp_driver_probe(struct pci_dev *pc=
i)
> >       if (dsp_driver > 0 && dsp_driver <=3D SND_INTEL_DSP_DRIVER_LAST)
> >               return dsp_driver;
> >
> > -     /*
> > -      * detect DSP by checking class/subclass/prog-id information
> > -      * class=3D04 subclass 03 prog-if 00: no DSP, use legacy driver
> > -      * class=3D04 subclass 01 prog-if 00: DSP is present
> > -      *  (and may be required e.g. for DMIC or SSP support)
> > -      * class=3D04 subclass 03 prog-if 80: use DSP or legacy mode
> > -      */
> > -     if (pci->class =3D=3D 0x040300)
> > +     ret =3D snd_intel_dsp_check_pci_class(pci);
> > +     if (ret =3D=3D -ENODEV)
> >               return SND_INTEL_DSP_DRIVER_LEGACY;
> > -     if (pci->class !=3D 0x040100 && pci->class !=3D 0x040380) {
> > +     if (ret < 0) {
> >               dev_err(&pci->dev, "Unknown PCI class/subclass/prog-if in=
formation (0x%06x) found, selecting HDAudio legacy driver\n", pci->class);
> >               return SND_INTEL_DSP_DRIVER_LEGACY;
> >       }
> >
> > -     dev_dbg(&pci->dev, "DSP detected with PCI class/subclass/prog-if =
info 0x%06x\n", pci->class);
> > +     dev_dbg(&pci->dev, "DSP detected with PCI class/subclass/prog-if =
info 0x%06x\n", ret);
> >
> >       /* find the configuration for the specific device */
> >       cfg =3D snd_intel_dsp_find_config(pci, config_table, ARRAY_SIZE(c=
onfig_table));
> > diff --git a/sound/soc/sof/intel/hda.c b/sound/soc/sof/intel/hda.c
> > index 9fc95806697e..42309d632f89 100644
> > --- a/sound/soc/sof/intel/hda.c
> > +++ b/sound/soc/sof/intel/hda.c
> > @@ -760,22 +760,21 @@ int hda_dsp_probe_early(struct snd_sof_dev *sdev)
> >
> >       if (!sdev->dspless_mode_selected) {
> >               /*
> > -              * detect DSP by checking class/subclass/prog-id informat=
ion
> > -              * class=3D04 subclass 03 prog-if 00: no DSP, legacy driv=
er is required
> > -              * class=3D04 subclass 01 prog-if 00: DSP is present
> > -              *   (and may be required e.g. for DMIC or SSP support)
> > -              * class=3D04 subclass 03 prog-if 80: either of DSP or le=
gacy mode works
> > +              * Detect DSP by checking PCI class/subclass/prog-if
> > +              * (see snd_intel_dsp_check_pci_class() for details).
> >                */
> > -             if (pci->class =3D=3D 0x040300) {
> > +             ret =3D snd_intel_dsp_check_pci_class(pci);
> > +             if (ret =3D=3D -ENODEV) {
> >                       dev_err(sdev->dev, "the DSP is not enabled on thi=
s platform, aborting probe\n");
> >                       return -ENODEV;
> > -             } else if (pci->class !=3D 0x040100 && pci->class !=3D 0x=
040380) {
> > +             }
> > +             if (ret < 0) {
> >                       dev_err(sdev->dev, "unknown PCI class/subclass/pr=
og-if 0x%06x found, aborting probe\n",
> >                               pci->class);
> >                       return -ENODEV;
> >               }
> >               dev_info_once(sdev->dev, "DSP detected with PCI class/sub=
class/prog-if 0x%06x\n",
> > -                           pci->class);
> > +                           ret);
> >       }
> >
> >       chip =3D get_chip_info(sdev->pdata);
> >
> > ---
> > base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> > change-id: 20261119-gauteng-audio-class-set-256f769ca134
> >
> > Best regards,
> > --
> > Steven 'Steve' Kendall <skend@chromium.org>
> >
