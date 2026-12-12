Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082007;
	b=47WdzCGJHyz+x9vQK0nfX4Fu+YwWZE9BbRUsD3jGfESKu5KrM3qR9k7b+qO2YJMIfNmR
	 VZd2rMNyWFVWDrpyRhdZVhQnIT2veGQu1EKpKCN+sG9kzS6RVMYZbNIGmZ59zGhsk+41P
	 xZmNbb0KvHoU/0CD7eTi1sfwtb4aNtld7UNk2Z8EBe1F8FkZ4vdqgkADae2hhg351+9ZT
	 big8zZse3If7uiJ5ntVUeOsy9Ycs6t/i/dXnkuYmZC+cG0md4Dpb+R1GCxUMBu1KXhrm2
	 YBKZ4/cJ/JL1eaM+Bbi7oWS8v4zTvT3RjFm5ITZ38nTtlt2A9x2RIZ6ejyw1XTkzV7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082007;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:
	 X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=X4ojZnqnGNlfTFENZ6u5TttLPc7gfLgf9Z1rlOXgotU=;
	b=umTsEz3md/pyDRtOYK0PDMEE0gWFuSjJt6K4r3zG52A29+1HTu1Z7ZhGm0BkSK8YwiUu
	 MLZXOr5zlfXwc4aDeVdx22I4Y7bfa/TjN4cWvcBhsJm58qhV7D1OumTRR0RR3qHacdCPF
	 BVvjNGer0CguRyNKfN0Jm+161z67P13YUXUtSds3MnYRa7KtryelQy6sfFuclDftsvjjG
	 N0b8QhH3Cuif+/vmErWqDZbF3ggFKezWoLH1Jedp62ad1DSWUoW3gniNea2BfAKCPMsdI
	 is7mxZ9FWxscewZ8naKGOlO8nNgG1dP9vjC551LX47YUjkpbGJE0VR8ZAMCnZsQgUaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=CaMMALfo;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6ZffWmMa;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=CaMMALfo;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6ZffWmMa;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF14D606A325;
	Sat, 12 Dec 2026 13:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF14D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=CaMMALfo;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6ZffWmMa;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=CaMMALfo;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6ZffWmMa
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 97709224C9;
	Sat, 12 Dec 2026 13:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797082004; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=X4ojZnqnGNlfTFENZ6u5TttLPc7gfLgf9Z1rlOXgotU=;
	b=CaMMALfoAOiDtznF13RWPGU7WvaNvKCA93064ZFEVNwHjUlvAMixzW0gC2oJjeTkogGtuy
	0+7Gkh4zPjD5iCo8AS+CRgfEnTU4GC9N7B2YKd2sironGVBFL7pd0G6OJK70a1K+Q+GHR9
	W85tI7K0tgdv14aoBz2yjye6seWqqsg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797082004;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=X4ojZnqnGNlfTFENZ6u5TttLPc7gfLgf9Z1rlOXgotU=;
	b=6ZffWmMaucHbpcKEJZKl6LD6muoCLhfEFxwYj77/1yldgsH5Aeo7bAUzcG4twAkNRZ+lYQ
	aIHZLVm/wZV2d0Bg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=CaMMALfo;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=6ZffWmMa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797082004; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=X4ojZnqnGNlfTFENZ6u5TttLPc7gfLgf9Z1rlOXgotU=;
	b=CaMMALfoAOiDtznF13RWPGU7WvaNvKCA93064ZFEVNwHjUlvAMixzW0gC2oJjeTkogGtuy
	0+7Gkh4zPjD5iCo8AS+CRgfEnTU4GC9N7B2YKd2sironGVBFL7pd0G6OJK70a1K+Q+GHR9
	W85tI7K0tgdv14aoBz2yjye6seWqqsg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797082004;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=X4ojZnqnGNlfTFENZ6u5TttLPc7gfLgf9Z1rlOXgotU=;
	b=6ZffWmMaucHbpcKEJZKl6LD6muoCLhfEFxwYj77/1yldgsH5Aeo7bAUzcG4twAkNRZ+lYQ
	aIHZLVm/wZV2d0Bg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BBF4F134B1;
	Sat, 12 Dec 2026 13:26:43 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id WG4zI5NLHWtFFgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sat, 12 Dec 2026 13:26:43 +0000
Date: Sat, 12 Dec 2026 14:26:43 +0100
Message-ID: <87jylewrxo.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: Steven 'Steve' Kendall <skend@chromium.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Mark Brown <broonie@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sound-open-firmware@alsa-project.org,
	linux-pci@vger.kernel.org
Subject: Re: [PATCH v4] ALSA: hda/intel-dsp-config: Override Apollo Lake PCI class on Gauteng W3S
In-Reply-To: <0b17a591-eaf5-4cd4-8773-ac50ec0c7191@linux.dev>
References: <20261211-gauteng-audio-class-set-v4-1-78a9689150c4@chromium.org>
	<0b17a591-eaf5-4cd4-8773-ac50ec0c7191@linux.dev>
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
X-Rspamd-Queue-Id: 97709224C9
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[15];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[chromium.org,perex.cz,suse.com,gmail.com,linux.intel.com,nxp.com,amd.com,kernel.org,vger.kernel.org,alsa-project.org];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim]
X-Spam-Level: 
X-Spam-Score: -12.51

On Sat, 12 Dec 2026 11:06:44 +0100,
Pierre-Louis Bossart wrote:
> 
> On 12/11/26 22:11, Steven 'Steve' Kendall wrote:
> > Gauteng Education Dept MODEL-W3S laptops advertise PCI class 0x040300
> > (HD Audio, no DSP) on the Intel Apollo Lake audio controller
> > ([8086:5a98]) even though the board uses an I2S ES8336 codec with no
> > analog HDA codec and the firmware otherwise sets up the DSP.
> > Consequently both snd_intel_dsp_driver_probe() and SOF's
> > hda_dsp_probe_early() reject the device for DSP use and fall back to
> > the legacy HDA driver.
> > 
> > Look up config_table[] before checking pci->class in
> > snd_intel_dsp_driver_probe() and bypass the PCI class check when an
> > entry matches via dmi_table, then add a Gauteng W3S Apollo Lake
> > ES8336 DMI entry selecting SOF. In SOF's hda_dsp_probe_early(), only
> > abort on PCI class 0x040300 when HDA_DSP_BAR (BAR 4) is absent.
> > This fixes internal speaker and headphone audio output but not jack
> > detection.
> > 
> > This patch and its initial changelog were generated by Google
> > Gemini during an interactive debugging session given
> > dmesg, lspci, DMI, and ACPI DSDT dumps from Gauteng W3S and MODEL-W3S
> > laptops to diagnose why SOF failed to bind. This change was tested
> > on physical MODEL-W3S hardware.
> 
> This device breaks one fundamental rule based on the PCI class, added
> some 7 years ago, and changing the rules adds a risk of breaking some
> devices, as shown by the Sashiko results.
> 
> If this is a one-off model, would there be any merit in using the
> dsp_driver kernel parameter to fix the detection problem?
> 
> Alternatively, if this is indeed a Chromebook, can't the bad PCI class
> information be fixed in CoreBoot?

If it's possible, that'd be easier than fixing the kernel.

After all, the workaround in intel-dspcfg side looks messier than I
expected.  As a conclusion, I guess the quirk in PCI core would be a
more straightforward solution; otherwise we'd need to modify the
existing code here and there as exceptions.


thanks,

Takashi
