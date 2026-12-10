Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895053;
	b=xdXK1uCZ0qSH/d8v4pA2wjxWV6fcdEGhtUC3mEmyZkG1xN406gsVGFb+AYmxmYv9cKgT
	 hofhYOfHOVJ95ih0984OOIHYxq+3JMCry1LFnJ5XuU0fFrksbikuWAIFFJ0WhekhPULIT
	 42XQYaJ7mBcvRYtWsMPytBW7jrXC7vVP9If2lmCYdbiN6TZprnl+vApTcdNEod5EBTuo/
	 1VEJik/UeMqPClvrvhkV+x1ACbj/MmSOKDM8UwUAm8wbyRPEBsuxmncVArLu4dpwugR+K
	 bsitgvnf0QjsDXn7hUhFY4lE+21XZXbE0KFc2ehFKUhKXuXl15nbVArFd3pIBX3NTQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895053;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=kGLey4EFtsz+yjlz75pWThNfhXmaG5oSjeadnX9Mbrs=;
	b=R8DsSBy99leKC/7QjZXoAkGopBdR5hxMuaLIzXhfI7w+cwEIiyPwU9pv71A91p4DSGdC
	 HEIiqP87HJjg6pVsKcKP4JR2baUghBKRDUJFAKZGHSA0jzpwlQ75lFQmSQFbTMmPxvofL
	 46T/5KIOVqtK++27yyWPNI1Cpc6BIBXUNto8OFplborrX/ch9GXtvo3zSvCBOP3XvoCiM
	 wC9ihQQYukBuiAA5m3Bp+oSMrFPXuwC736gRVm4gQ5nvzhifShKJgotkDse4V6okY/qkn
	 qFkLzyqqsL21oogzcqAjGI6YHtCjX5xyXSYS8ALvmaZq190ttW04ctnUkbTWaGjzU+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=J4NdoN+9;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aGlFWoX5;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=J4NdoN+9;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aGlFWoX5;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F57B606A327;
	Thu, 10 Dec 2026 09:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F57B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=J4NdoN+9;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aGlFWoX5;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=J4NdoN+9;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aGlFWoX5
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 0D15F1F750;
	Thu, 10 Dec 2026 09:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796895051; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=kGLey4EFtsz+yjlz75pWThNfhXmaG5oSjeadnX9Mbrs=;
	b=J4NdoN+9njAXcbe/NfADb5SS0jc/yuQyCBB6Lh2nRiNAWlnXF4uOzwT7oE0JhaY+s4rfyQ
	FWsnCxRi44+2UPSLJNfUAe1rlWb0MXD0hVItFReEadFd4xKbSC0O/RFBuQlHVC229wHZcD
	9yQxK1xJcjo5uB/DSCwbgkx+12L6UyA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796895051;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=kGLey4EFtsz+yjlz75pWThNfhXmaG5oSjeadnX9Mbrs=;
	b=aGlFWoX5Qu2w9l+tS2tQIEwD/eCbBvVwjKDVCOnIAOHf/O97tQyPI4M1b0cJD1T4dTHN7x
	ffhFV56lFxd6r8DQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=J4NdoN+9;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=aGlFWoX5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796895051; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=kGLey4EFtsz+yjlz75pWThNfhXmaG5oSjeadnX9Mbrs=;
	b=J4NdoN+9njAXcbe/NfADb5SS0jc/yuQyCBB6Lh2nRiNAWlnXF4uOzwT7oE0JhaY+s4rfyQ
	FWsnCxRi44+2UPSLJNfUAe1rlWb0MXD0hVItFReEadFd4xKbSC0O/RFBuQlHVC229wHZcD
	9yQxK1xJcjo5uB/DSCwbgkx+12L6UyA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796895051;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=kGLey4EFtsz+yjlz75pWThNfhXmaG5oSjeadnX9Mbrs=;
	b=aGlFWoX5Qu2w9l+tS2tQIEwD/eCbBvVwjKDVCOnIAOHf/O97tQyPI4M1b0cJD1T4dTHN7x
	ffhFV56lFxd6r8DQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 828FE134AB;
	Thu, 10 Dec 2026 09:30:50 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 40FZFkpxGmuhLQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 10 Dec 2026 09:30:50 +0000
Date: Thu, 10 Dec 2026 10:30:49 +0100
Message-ID: <87pkv98oty.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Steven Kendall <skend@chromium.org>
Cc: Takashi Iwai <tiwai@suse.de>,
	Jaroslav Kysela <perex@perex.cz>,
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
In-Reply-To: <CAB1bpFC7zYpLEazddSqzT+7y2kHu8aKqAONajqGscwyNxfTimw@mail.gmail.com>
References: <20261208-gauteng-audio-class-set-v3-1-b8310e16c75e@chromium.org>
	<87y09yc1nb.wl-tiwai@suse.de>
	<CAB1bpFC7zYpLEazddSqzT+7y2kHu8aKqAONajqGscwyNxfTimw@mail.gmail.com>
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
X-Rspamd-Queue-Id: 0D15F1F750
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[16];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.de,perex.cz,suse.com,gmail.com,linux.intel.com,nxp.com,linux.dev,amd.com,kernel.org,vger.kernel.org,alsa-project.org];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.51

On Wed, 09 Dec 2026 21:58:19 +0100,
Steven Kendall wrote:
> 
> Thanks for the feedback. In version 1 I had this implemented as a PCI
> quirk (I believe as you describe), but I received feedback that it
> should be moved here. I'm open to implementing it in either location.

Hm, OK, we can do it in intel-dspcfg, too, but it should be simpler,
not dealing with an exception of an exception of an exception.

Basically, when the config table matches with a DMI entry, we can use
that configuration without checking the PCI class -- the DMI entry is
to override the broken BIOS configuration, after all.

So, in addition to the change like below, you can add your device's
entry to config_table to override to SOF.

Does it work for you?


thanks,

Takashi

-- 8< --
--- a/sound/hda/core/intel-dsp-config.c
+++ b/sound/hda/core/intel-dsp-config.c
@@ -703,6 +703,11 @@ int snd_intel_dsp_driver_probe(struct pci_dev *pci)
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
@@ -719,12 +724,11 @@ int snd_intel_dsp_driver_probe(struct pci_dev *pci)
 
 	dev_dbg(&pci->dev, "DSP detected with PCI class/subclass/prog-if info 0x%06x\n", pci->class);
 
-	/* find the configuration for the specific device */
-	cfg = snd_intel_dsp_find_config(pci, config_table, ARRAY_SIZE(config_table));
 	if (!cfg)
 		return IS_ENABLED(CONFIG_SND_HDA_INTEL) ?
 			SND_INTEL_DSP_DRIVER_LEGACY : SND_INTEL_DSP_DRIVER_ANY;
 
+ found:
 	if (cfg->flags & FLAG_SOF) {
 		if (cfg->flags & FLAG_SOF_ONLY_IF_SOUNDWIRE &&
 		    snd_intel_dsp_check_soundwire(pci) > 0) {
