Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129689;
	b=HHqdmxZ4pR4weA5oRTHmzaGNaCIc+BPbFJooKTVkOyeIleRzewgikVrJvt41y4ROF1Pk
	 wV1DldUUeDF0mPYv4HItFcRq0wOdfl8N9m9Fh/UPEY+VPf5nLHhUf4qqFxniVz3ZgrxlF
	 cb5mUbykxWkgDLCtnBiQqI53uWexkMKTYQpCF2HuAA+nHWzuTAB8L5O7I7c01L9AMDyhc
	 COHzr8aEKth/R+ebKVpuLSr50/f9GensgoQAOXAKnwIX9r2SNHaFRfmwCxYPkXVb/6nXM
	 xt8ukVhmpQ+J4B98TNhU9MtZOPTUiE4DOas2SvACcvFaajwifBBc62B3pXt/C6TNq7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3jHD/E5UxoShuOvyUK9bmdz0f9qYxl/sj6g2EsAgITU=;
	b=eUQZbhatvycWyYsMpeM5rq/RS/u0OG4mziRqzEEHZTuAmYy5brO47HWPkZsKaQTPpmeR
	 OdAYRruRtHr6RezFmMjNsBKDrLuBRh3iDAmlDxk0i6lGUCbpO6EdsEA8DUITh4cJ1pZC6
	 YrfieveH/LUlXlNrSnwBv1hWMKenu4WCQkug+Uy9uytTKBfMt8D05kB5ixiU5hCAVgwnL
	 euxOPNwsEERuLXisRyOkjMPuo93c8HB2585mHn2uhMCjEYy3/Ig1qQjBrlYtLxMmhxspv
	 6vFHEfs9tK8MvWGbrGim0zbPEEZNNc88SKSHch3ryw1FklM28ZOdNTTzd7rFxvJJHPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vin5oGDR;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CA3606A31D
	for <linux-pci@vger.kernel.org>; Sun, 13 Dec 2026 02:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68CA3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vin5oGDR
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386bd881d39so4667253eec.1
        for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 18:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797129688; x=1797734488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3jHD/E5UxoShuOvyUK9bmdz0f9qYxl/sj6g2EsAgITU=;
        b=Vin5oGDRZj5LiLcDk3WiIUyAX14FdcH0M9x26RQHy6OgUmo/ClrxUj3CJ8mIzQG28+
         HwYUBxOtEvZ0yRV5mcUpx6S/PZhP94oihh4HfReewPP69yhQQD6XcUCnRRmNKnMerX3e
         NgO4YEuiHTnuox2f28GSYJibetpy+9VN5SctEc55FJ6ZlfLG7ciCOCjIjF3Q0QwSLXEv
         WFf9ZACdCLHMNu9/W9KbQp8AHel44bJEsLX6isIneC8Q3Htqnl9pc2LSZpKH/Fnba23L
         a4KVtNcpPTrwpkh8Zn28u/ELQPSPDVVS2uHo8vUgaf6zgaHAzgPCnywmdFJbTMHuhK/x
         cEdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129688; x=1797734488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3jHD/E5UxoShuOvyUK9bmdz0f9qYxl/sj6g2EsAgITU=;
        b=hRk1FroJh16JApGLjuyPpW5Yz4qROuHZbWx9OHGIFnLKse/XQFjq6QLtugqtlH04oG
         XdeMN7BLF333OAEES456xSJu88hww9bWcmibjulZklezXC9NrjqcApn6TZ5twj4MwMb+
         r2h7MVyW6Ja+dezNKyRpKpHQQXdBtKPKWooHZ2HVeMbGcjusQnEeaEG3bzK3qMWZyg8j
         UCKKJ/TA/UwJd6U1GqzSQypRK18iEBElao/25me4F1cobl9SOIbk9JZo7NloSFbpk3il
         7SnLQ7/4naKDZbfdIdE3KfajyCcwsvIjlFtq81dc+kGKVacGrZrEImnwomOFhD0Xfh1m
         fNKw==
X-Forwarded-Encrypted: i=1; AL+hErH6Gm1e1jhhPd5xTilIW7tAFBHfpCVNU0b5sTKJPKq9qiMmAwRrFU49fjqa3DJqUhLhKMzQp16Dehk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuazrpUac7ah/2pYQArR/8KShQEfMNnymFwC5xvmafn4Cn3waL
	CV5gmcPGrwLPmTwLsl9RU1/vEgPFjBJbagmYGfPOxUChGpybsdyQJ52V
X-Gm-Gg: AZFdTZcMwcGbdRm/l9w10IFd+3kaJcUleXgG0cXYSZ75MVs35gaU0dmc6I14MW7CDYu
	8I2VpwFTSwGCoIsIHxAqzaZ/SyzvBvcPykpoChDqnCTBmfeLukWuERlYt4nlnRDaxVflOMI6TjQ
	wQaL9OvND2G2euhDUTDcWBnl6spyBg3uhy+L9y4rbBEPJPEg+8Y8g42mMs4Jm/BubVD/4cX8oqf
	Lgx5nz+F0bc96PTW+zn8M0DPerxmj62n4f+2bou1hbiTqUNVwKStxqdP7ztigpYL6YG9ftZh9zM
	O2GiRy5XeCqQx2wib5xF/CYv0pQpWVkATVpX4uZViSMdQBm1NyDJ+6R30wm7Jql24JEguv9yNVj
	eKhxcR2IatAi4q8MwwpeoedoqLHmDSL0rrsaOFFEeSEbpVlpNBDDQ2Vk04Go+lx7O6zyLJByhJ9
	NI/G8UfT8MWmRXGSZlhr3az0SpdFQXtjPIoWUtxzzIeqfBRaiMNgLZYby0r5MVWDYjcsXEI0VCF
	3FRLJ0dJvRug3tLxY8cNmYXKnoqeATpenTq7aVBBkG37dIoCaR6tlmOhfE7DOgvlqpHg5+4Jc10
	K2IEZwe4glxqrUwa0joMqcDAJtF0RM1wrwjf9wzCyJ+bjt/fuOAFor63dqzMT5zrmZDP6RxVo/Z
	fSDe9u/tthaY7qNbxUDafCyLwyXu3rpSy4qanhtgWcf3M3MalySqIol5COkcIYQ==
X-Received: by 2002:a05:7301:380b:b0:387:4cfc:7ea0 with SMTP id 5a478bee46e88-389fc803ef9mr2274159eec.2.1797129688493;
        Sat, 12 Dec 2026 18:41:28 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm22174030eec.6.2026.12.12.18.41.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:41:27 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: mani@kernel.org
Cc: jeff.hugo@oss.qualcomm.com,
	slark_xiao@163.com,
	mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-pci@vger.kernel.org
Subject: Re: bus: mhi: host: pci_generic: DW5930e does not come back from D3cold on a Latitude 9420
Date: Sun, 13 Dec 2026 11:41:24 +0900
Message-ID: <20261213024124.3949740-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axafv71RtE4Yt4Aq@debian>
References: <20261106141605.2918662-1-sammiee5311@gmail.com> <axafv71RtE4Yt4Aq@debian>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Mani,

On Mon, Dec 07, 2026 at 12:07:27PM +0000, Manivannan Sadhasivam wrote:
> 2f4ddf2bd1ba ACPI: scan: Stop calling acpi_bus_init_power() early
> 5636eebb7bb1 ACPI: PM: Drop parent state update from acpi_device_get_power()
>
> Try reverting them separately and see if it helps. If not, then I'd suggest
> running git bisect to find the real culprit.

Thanks for the pointers. I tried both on v7.4-rc6. Reverting
2f4ddf2bd1ba (together with its fix b91ad39f29ce, which conflicts
otherwise) or 5636eebb7bb1 does not change anything. The first resume
still fails with -22, and the loop repeats about every 58 seconds.

I then looked for a good kernel to start a bisect from, and found none.
Mainline 6.1.193, 6.6.164 and 6.12.121 fail too. On these kernels the
first resume from D3cold after boot works, and the second one fails.
It starts with the same "Unable to change power state from D3cold to
D0, device inaccessible", and about 20 seconds later:

  mhi mhi0: Did not enter M0 state, MHI state: M3, PM state: M3->M0
  mhi-pci-generic 0000:a5:00.0: failed to resume device: -5

The recovery then brings the modem back, it runtime suspends again,
and the failure repeats about every 80 seconds.

The 6.1 kernel runs without DMA remapping and logs no DMAR faults, but
it fails the same way. So the DMAR faults look like a result of the
failure, not its cause.

So this does not look like a regression. It looks like the modem does
not fully come back from D3cold on this machine, as you said. I will
take it to the PCI and ACPI side next, unless you would like me to try
something on the MHI side first.

Tested on the same Latitude 9420, with Claude Code's help.

Best regards,
HyeongJun An
