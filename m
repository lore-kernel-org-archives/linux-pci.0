Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804013;
	b=ZpoXbA3h6oTae+aalygrquHrHO8SL51cQzgsU28gsJfpqZp3orLeG89YjNbh9AaeeEDh
	 JfEro4aCIS0Qd90jVdsx+U6/gq3PxLT7Xrnmcx2dUHEcdC7Z24rHevtgsybxjR8hTLqja
	 OzDt8Pdff++rxQRPZOK6qMpIAjhItqd67UFTvNbBbRaerijqwsP2nLsxa0XrpJ7ub7g7D
	 /UhW3fYUbxuRvhz7qt4W4Jdx6uaC/GXA+M4XtuuFDPzh/xjvct9vyHHjDt0L9j38lFhuu
	 D/WE1GW474WIDvVDjtWfdihtjtp6l622ZdK8EQPNNL9x7WfOyiPXpi0CN6tObesBR6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804013;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=TG5DABh6cs7Q7qst23ack4fYNgzcWmV7QhcOe5ENlJo=;
	b=1OcDjlB5LIQbFqLBhZLkDcuy+f6+QeNgNogKwgetrNDI137Nu+v3INf2etSHR6CUOqE2
	 WDOb/BkOXVWbcG5Ty2LPjczYwBNetHxoXIKpl1+qkPWY70xhFs62RpGgHQu/wMN2kL1FY
	 1n4tNZmok1ZbA4Olmh2+o6vGrLF3G03i8L/uk5E0XEINA3eObrHE6Esnu6cj79C7R+LEp
	 KE364rUI4ynnhO5S6Isjbjucl/AZJ0xfgqvanL+SfKtd0q/OfpLRJMbZ3Sl1pp4iXY0bR
	 6pV+AcBm+ZaVy3dPivkHAuEc5ekekkLCnLLDGFhMzK5F+/8CEhMFRfNasKcfYX9WR9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="zydcw/Dt";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Dnp83LaV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="zydcw/Dt";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Dnp83LaV;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB743606A31D;
	Wed,  9 Dec 2026 08:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB743606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zydcw/Dt;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Dnp83LaV;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zydcw/Dt;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Dnp83LaV
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 852E91F812;
	Wed,  9 Dec 2026 08:13:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796804009; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TG5DABh6cs7Q7qst23ack4fYNgzcWmV7QhcOe5ENlJo=;
	b=zydcw/DtZp37Je3J5cMel9+wQFI+ajOgq6CHGCHHK4FFkbt8OKtklmWci8qw77oSPlVa/j
	lQe2TE5MNtIII73vSafqLIlpQxdzQ3nRnQdnsraRyQMXSkM71Rl/QAj8zeB8q/lJsTM8tD
	pQmpTdzMesCnCmxd9YDT4VZp570TJXs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796804009;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TG5DABh6cs7Q7qst23ack4fYNgzcWmV7QhcOe5ENlJo=;
	b=Dnp83LaVgRPuU10E9HWACRpM+8ZhM18uvtNkQa22lbnZrPo2xiHNBK8NbxvdWLAS4nmu1S
	t5l4LrbKVqPSjbCw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796804009; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TG5DABh6cs7Q7qst23ack4fYNgzcWmV7QhcOe5ENlJo=;
	b=zydcw/DtZp37Je3J5cMel9+wQFI+ajOgq6CHGCHHK4FFkbt8OKtklmWci8qw77oSPlVa/j
	lQe2TE5MNtIII73vSafqLIlpQxdzQ3nRnQdnsraRyQMXSkM71Rl/QAj8zeB8q/lJsTM8tD
	pQmpTdzMesCnCmxd9YDT4VZp570TJXs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796804009;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TG5DABh6cs7Q7qst23ack4fYNgzcWmV7QhcOe5ENlJo=;
	b=Dnp83LaVgRPuU10E9HWACRpM+8ZhM18uvtNkQa22lbnZrPo2xiHNBK8NbxvdWLAS4nmu1S
	t5l4LrbKVqPSjbCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 02D6A134AB;
	Wed,  9 Dec 2026 08:13:28 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 9enMMqgNGWuyAQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 09 Dec 2026 08:13:28 +0000
Date: Wed, 09 Dec 2026 09:13:28 +0100
Message-ID: <87y09yc1nb.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Steven 'Steve' Kendall <skend@chromium.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Mark Brown <broonie@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sound-open-firmware@alsa-project.org,
	linux-pci@vger.kernel.org
Subject: Re: [PATCH v3] ALSA: hda/intel-dsp-config: Override Apollo Lake PCI class on Gauteng W3S
In-Reply-To: <20261208-gauteng-audio-class-set-v3-1-b8310e16c75e@chromium.org>
References: <20261208-gauteng-audio-class-set-v3-1-b8310e16c75e@chromium.org>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[15];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_CC(0.00)[perex.cz,suse.com,gmail.com,linux.intel.com,nxp.com,linux.dev,amd.com,kernel.org,vger.kernel.org,alsa-project.org];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[msgid.link:url,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30

On Tue, 08 Dec 2026 22:08:55 +0100,
Steven 'Steve' Kendall wrote:
> 
> Gauteng Education Dept MODEL-W3S laptops advertise PCI class 0x040300
> (HD Audio, no DSP) on the Intel Apollo Lake audio controller
> ([8086:5a98]) even though the board uses an I2S ES8336 codec with no
> analog HDA codec and the firmware otherwise sets up the DSP.
> Consequently both snd_intel_dsp_driver_probe() and SOF's
> hda_dsp_probe_early() reject the device for DSP use and fall back to
> the legacy HDA driver.
> 
> Add a shared snd_intel_dsp_check_pci_class() helper in
> intel-dsp-config that treats PCI class 0x040300 as 0x040100 on
> Gauteng W3S Apollo Lake systems without modifying pci->class, and use
> it from both snd_intel_dsp_driver_probe() and hda_dsp_probe_early()
> so SOF can claim the device. This fixes internal speaker and
> headphone audio output but not jack detection.
> 
> This patch and its initial changelog were generated by Google
> Gemini during an interactive debugging session given
> dmesg, lspci, DMI, and ACPI DSDT dumps from Gauteng W3S and MODEL-W3S
> laptops to diagnose why SOF failed to bind. This change was tested
> on physical MODEL-W3S hardware.
> 
> Signed-off-by: Steven 'Steve' Kendall <skend@chromium.org>

Hmm, isn't this better done in the PCI core quirk, instead?
It's basically a correction of a wrongly reported PCI class.


thanks,

Takashi


> ---
> Changes in v3:
> - Fix Signed-off-by line
> - Link to v2: https://patch.msgid.link/20261208-gauteng-audio-class-set-v2-1-fb62213aa5f1@chromium.org
> 
> Changes in v2:
> - Move the DMI quirk out of drivers/pci/quirks.c into
>   sound/hda/core/intel-dsp-config.c. 
> - Link to v1: https://patch.msgid.link/20261119-gauteng-audio-class-set-v1-1-e81d6fd620ad@chromium.org
> ---
>  include/sound/intel-dsp-config.h  |  9 ++++++
>  sound/hda/core/intel-dsp-config.c | 68 +++++++++++++++++++++++++++++++++------
>  sound/soc/sof/intel/hda.c         | 15 ++++-----
>  3 files changed, 74 insertions(+), 18 deletions(-)
> 
> diff --git a/include/sound/intel-dsp-config.h b/include/sound/intel-dsp-config.h
> index 34c975910574..ec584227fd98 100644
> --- a/include/sound/intel-dsp-config.h
> +++ b/include/sound/intel-dsp-config.h
> @@ -8,6 +8,8 @@
>  #ifndef __INTEL_DSP_CONFIG_H__
>  #define __INTEL_DSP_CONFIG_H__
>  
> +#include <linux/pci_ids.h>
> +
>  struct pci_dev;
>  
>  enum {
> @@ -21,11 +23,18 @@ enum {
>  
>  #if IS_ENABLED(CONFIG_SND_INTEL_DSP_CONFIG)
>  
> +int snd_intel_dsp_check_pci_class(struct pci_dev *pci);
>  int snd_intel_dsp_driver_probe(struct pci_dev *pci);
>  int snd_intel_acpi_dsp_driver_probe(struct device *dev, const u8 acpi_hid[ACPI_ID_LEN]);
>  
>  #else
>  
> +static inline int snd_intel_dsp_check_pci_class(struct pci_dev *pci)
> +{
> +	/* Assume DSP is present when CONFIG_SND_INTEL_DSP_CONFIG is disabled */
> +	return PCI_CLASS_MULTIMEDIA_AUDIO << 8;
> +}
> +
>  static inline int snd_intel_dsp_driver_probe(struct pci_dev *pci)
>  {
>  	return SND_INTEL_DSP_DRIVER_ANY;
> diff --git a/sound/hda/core/intel-dsp-config.c b/sound/hda/core/intel-dsp-config.c
> index f0a44fd111f3..d11fa89c5553 100644
> --- a/sound/hda/core/intel-dsp-config.c
> +++ b/sound/hda/core/intel-dsp-config.c
> @@ -678,9 +678,63 @@ static int snd_intel_dsp_check_soundwire(struct pci_dev *pci)
>  }
>  #endif
>  
> +/*
> + * Gauteng Education Dept MODEL-W3S laptops report PCI class 0x040300
> + * (HD Audio, no DSP) on the Apollo Lake audio controller ([8086:5a98])
> + * even though the Audio DSP (BAR 4), NHLT ACPI table, and I2S ESSX8336
> + * codec are enabled and no analog HDA codec is present.
> + */
> +static const struct dmi_system_id dsp_pci_class_quirk_table[] = {
> +	{
> +		.ident = "Gauteng Education Dept W3S",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Gauteng Education Dept"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "W3S"),
> +		}
> +	},
> +	{}
> +};
> +
> +/**
> + * snd_intel_dsp_check_pci_class - Check PCI class for Intel Audio DSP presence
> + * @pci: PCI device
> + *
> + * Return: effective PCI class (0x040100 or 0x040380) if DSP is present,
> + * -ENODEV if PCI class indicates legacy HDA only (0x040300), or
> + * -EINVAL for an unrecognized PCI class.
> + */
> +int snd_intel_dsp_check_pci_class(struct pci_dev *pci)
> +{
> +	u32 class = pci->class;
> +
> +	if (pci->vendor == PCI_VENDOR_ID_INTEL &&
> +	    pci->device == PCI_DEVICE_ID_INTEL_HDA_APL &&
> +	    class == 0x040300 &&
> +	    dmi_check_system(dsp_pci_class_quirk_table)) {
> +		dev_info_once(&pci->dev, FW_BUG "Overriding PCI class 0x040300 -> 0x040100\n");
> +		class = 0x040100;
> +	}
> +
> +	/*
> +	 * detect DSP by checking class/subclass/prog-id information
> +	 * class=04 subclass 03 prog-if 00: no DSP, use legacy driver
> +	 * class=04 subclass 01 prog-if 00: DSP is present
> +	 *  (and may be required e.g. for DMIC or SSP support)
> +	 * class=04 subclass 03 prog-if 80: use DSP or legacy mode
> +	 */
> +	if (class == 0x040300)
> +		return -ENODEV;
> +	if (class != 0x040100 && class != 0x040380)
> +		return -EINVAL;
> +
> +	return class;
> +}
> +EXPORT_SYMBOL_GPL(snd_intel_dsp_check_pci_class);
> +
>  int snd_intel_dsp_driver_probe(struct pci_dev *pci)
>  {
>  	const struct config_entry *cfg;
> +	int ret;
>  
>  	/* Intel vendor only */
>  	if (pci->vendor != PCI_VENDOR_ID_INTEL)
> @@ -703,21 +757,15 @@ int snd_intel_dsp_driver_probe(struct pci_dev *pci)
>  	if (dsp_driver > 0 && dsp_driver <= SND_INTEL_DSP_DRIVER_LAST)
>  		return dsp_driver;
>  
> -	/*
> -	 * detect DSP by checking class/subclass/prog-id information
> -	 * class=04 subclass 03 prog-if 00: no DSP, use legacy driver
> -	 * class=04 subclass 01 prog-if 00: DSP is present
> -	 *  (and may be required e.g. for DMIC or SSP support)
> -	 * class=04 subclass 03 prog-if 80: use DSP or legacy mode
> -	 */
> -	if (pci->class == 0x040300)
> +	ret = snd_intel_dsp_check_pci_class(pci);
> +	if (ret == -ENODEV)
>  		return SND_INTEL_DSP_DRIVER_LEGACY;
> -	if (pci->class != 0x040100 && pci->class != 0x040380) {
> +	if (ret < 0) {
>  		dev_err(&pci->dev, "Unknown PCI class/subclass/prog-if information (0x%06x) found, selecting HDAudio legacy driver\n", pci->class);
>  		return SND_INTEL_DSP_DRIVER_LEGACY;
>  	}
>  
> -	dev_dbg(&pci->dev, "DSP detected with PCI class/subclass/prog-if info 0x%06x\n", pci->class);
> +	dev_dbg(&pci->dev, "DSP detected with PCI class/subclass/prog-if info 0x%06x\n", ret);
>  
>  	/* find the configuration for the specific device */
>  	cfg = snd_intel_dsp_find_config(pci, config_table, ARRAY_SIZE(config_table));
> diff --git a/sound/soc/sof/intel/hda.c b/sound/soc/sof/intel/hda.c
> index 9fc95806697e..42309d632f89 100644
> --- a/sound/soc/sof/intel/hda.c
> +++ b/sound/soc/sof/intel/hda.c
> @@ -760,22 +760,21 @@ int hda_dsp_probe_early(struct snd_sof_dev *sdev)
>  
>  	if (!sdev->dspless_mode_selected) {
>  		/*
> -		 * detect DSP by checking class/subclass/prog-id information
> -		 * class=04 subclass 03 prog-if 00: no DSP, legacy driver is required
> -		 * class=04 subclass 01 prog-if 00: DSP is present
> -		 *   (and may be required e.g. for DMIC or SSP support)
> -		 * class=04 subclass 03 prog-if 80: either of DSP or legacy mode works
> +		 * Detect DSP by checking PCI class/subclass/prog-if
> +		 * (see snd_intel_dsp_check_pci_class() for details).
>  		 */
> -		if (pci->class == 0x040300) {
> +		ret = snd_intel_dsp_check_pci_class(pci);
> +		if (ret == -ENODEV) {
>  			dev_err(sdev->dev, "the DSP is not enabled on this platform, aborting probe\n");
>  			return -ENODEV;
> -		} else if (pci->class != 0x040100 && pci->class != 0x040380) {
> +		}
> +		if (ret < 0) {
>  			dev_err(sdev->dev, "unknown PCI class/subclass/prog-if 0x%06x found, aborting probe\n",
>  				pci->class);
>  			return -ENODEV;
>  		}
>  		dev_info_once(sdev->dev, "DSP detected with PCI class/subclass/prog-if 0x%06x\n",
> -			      pci->class);
> +			      ret);
>  	}
>  
>  	chip = get_chip_info(sdev->pdata);
> 
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261119-gauteng-audio-class-set-256f769ca134
> 
> Best regards,
> --  
> Steven 'Steve' Kendall <skend@chromium.org>
> 
