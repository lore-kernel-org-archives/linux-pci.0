Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071017;
	b=DSpzV9ALZjMZ+T1R3ED7x8zQX47NmtBWy7CqTcQ8kAs11C00yQDwgtSdxAmDtFbQHoYf
	 xr6eHMh9iTXnHrcyPbDJ58KK69jUt9QyxoOPr79w8a3vPC7RpkD6eSoappnmZif7ZHoCS
	 ig/bqEa7Of8i/W7HT6n8TK66j0wo78+HGtXokGjbqleaDSxEabQ2dNd79kWYcwxaJHt8V
	 TDRdOEdCXbPbNMRV14VfjW0eNUKjQ4ZQiePzbPYMSB/rp61J06+MO2jaA7s3DhxdSkzaQ
	 jwjrdIc+hyYcTE4m3bttBpZ9THUpqgcYrELgsV+JsbIuexFGhGavsgxhMP+6vR4xOsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071017;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=1UPZzgevJBRDqogf3sAz6lcvWLdrS6lHjSZCOgiH8Wc=;
	b=G8a0SocWRKlbos9zW40I3o5893ufsewmIPyC1klbcYBYVCYOrHVw5oP8r0mSS6rta5q+
	 5e6HOGJhjZ75mQD9ETwYAtsk/sKwIETUMPnj5hEEDOS59KM2wzrPVWLunM9X30ITGhKi0
	 mD/C1ipcqjZ45Z4jUROBKmJEjXIwMlOd28kUqJS2Y+j2DVkieaaqsrF1Xv1N2C5q5UIt1
	 DdE1pKlcqYM8mdK8bdgMH9/J7smtqwgBBIu7rsrQ5pKj83xkqZQnK+YxRzNnzIqtjQKqe
	 9OLZd2CmOngoemPvW9H8KCnxY239dlc4i3zDjZ8gOEP8wZyF9w82mUyW098tDYwRJnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Dcqc7B9M;
	arc=none smtp.remote-ip=95.215.58.2
Received: from mta1.migadu.com (out-2.mta1.migadu.com [95.215.58.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2133606A31A
	for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 10:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2133606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Dcqc7B9M
X-Envelope-To: linux-pci@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zZzAGB6PGKd4FELjSv0HDFQG3xUi2sZMRP+1oFib+cg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797071014; v=1; x=1797675814;
 b=Dcqc7B9M0nl7WhCPCy8FLzbmOwz/vRAioUbDNfrFCTKcUMks0o87i8OnDE1WYR7zwvGJD2KX
 JaRKeGoqycMWWpVEyjnynGjr+s+AVl0wxlsBa6ej2dEJPs8HbabFpRIY06DnrX5b9I3s/bx4a2x
 Ftg5BM29fPZsvO0YJ2DGN0vo=
X-Envelope-To: linux-pci@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8bf3dc3f77b7150a;
	Sat, 12 Dec 2026 10:23:34 +0000
X-Mizu-Trace-ID: 8bf3dc3f77b7150a
X-Migadu-Flow: FLOW_OUT
Message-ID: <0b17a591-eaf5-4cd4-8773-ac50ec0c7191@linux.dev>
Date: Sat, 12 Dec 2026 11:06:44 +0100
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] ALSA: hda/intel-dsp-config: Override Apollo Lake PCI
 class on Gauteng W3S
To: Steven 'Steve' Kendall <skend@chromium.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 Liam Girdwood <lgirdwood@gmail.com>,
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Daniel Baluta <daniel.baluta@nxp.com>,
 Kai Vehmanen <kai.vehmanen@linux.intel.com>,
 Vijendar Mukunda <Vijendar.Mukunda@amd.com>, Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 sound-open-firmware@alsa-project.org, linux-pci@vger.kernel.org
References: <20261211-gauteng-audio-class-set-v4-1-78a9689150c4@chromium.org>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261211-gauteng-audio-class-set-v4-1-78a9689150c4@chromium.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 22:11, Steven 'Steve' Kendall wrote:
> Gauteng Education Dept MODEL-W3S laptops advertise PCI class 0x040300
> (HD Audio, no DSP) on the Intel Apollo Lake audio controller
> ([8086:5a98]) even though the board uses an I2S ES8336 codec with no
> analog HDA codec and the firmware otherwise sets up the DSP.
> Consequently both snd_intel_dsp_driver_probe() and SOF's
> hda_dsp_probe_early() reject the device for DSP use and fall back to
> the legacy HDA driver.
> 
> Look up config_table[] before checking pci->class in
> snd_intel_dsp_driver_probe() and bypass the PCI class check when an
> entry matches via dmi_table, then add a Gauteng W3S Apollo Lake
> ES8336 DMI entry selecting SOF. In SOF's hda_dsp_probe_early(), only
> abort on PCI class 0x040300 when HDA_DSP_BAR (BAR 4) is absent.
> This fixes internal speaker and headphone audio output but not jack
> detection.
> 
> This patch and its initial changelog were generated by Google
> Gemini during an interactive debugging session given
> dmesg, lspci, DMI, and ACPI DSDT dumps from Gauteng W3S and MODEL-W3S
> laptops to diagnose why SOF failed to bind. This change was tested
> on physical MODEL-W3S hardware.

This device breaks one fundamental rule based on the PCI class, added
some 7 years ago, and changing the rules adds a risk of breaking some
devices, as shown by the Sashiko results.

If this is a one-off model, would there be any merit in using the
dsp_driver kernel parameter to fix the detection problem?

Alternatively, if this is indeed a Chromebook, can't the bad PCI class
information be fixed in CoreBoot?

In addition, what's the deal with jack detection? This can't possibly be
related to the SOF driver selection, are you saying there are more
problems on the codec driver side? Wouldn't be a big surprise, I tried
to help with this codec but gave up.

