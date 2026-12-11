Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962187;
	b=SsTlGNucpZBUXRyb8RVQT15gviJSXYOLzt6F+Zn8h8Dvh8x09Rm4RuDWOPy1lHqK+J85
	 nB9HG7aUUf5wmW3DWYarngaiiJrrptNjsuJ6OS8jNkBLOhp/5yVMkyosAXEHqrZG2SZbR
	 D5wXsq6OwdSTk4YVSyhN3YuM0AJ4lLg+UB/Txljsn70gAriIqNHIToI1BzYe5MULGbrrD
	 DB4pWbxFB+n6m+5dFDLIYh8kQNt0JJPBYBqUqlR9xkrcYoKfxxwbQ68xAEazetMrbKlZf
	 tSfqhRirq1OdlP5RDzPogleQaQCfi3NO55JuSEayA9gi04WFmfI5tOXCjJZ3nr16uPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G+15RcpF5fuJcQC66HAg9YYkftvxjRaQOo5958Rgecc=;
	b=u6l/tkaR3GvNFgkkT6sZYa+e+aXkN5wXXHd/I38WRL4uDbBBTwXUBoQaDTglYW5IIoZ9
	 fo2dxRggXEBsofNmO5QdSDSrVJ9xE2Iu5TmqwCJ6jMC2X5R0JsVVFMPTgV3E+IGROIuFu
	 KpGoC3T1J1ZBkmv3nCobCRDiT1Yt7P2sm/anGJx4wzurfeBi9CP7Cw7NR3m5R7ls0lJnu
	 Q50hFA9vHC4dJ5gSMJmkUBkxajyDKiuuU88QwdIhb5ZCdjyPPYuTBcndK7aIAaSw+izyt
	 Z0LlFj1XjOSZHlfLzKPJ7pIv5mNGsl5nrCnYV3SasPz9W7IM3XXDWjxgCCewSMVfkHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9UlVGas;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73D3606A32E
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 04:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D73D3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9UlVGas
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f0440f49f4so5652375ad.0
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 20:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796962186; x=1797566986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+15RcpF5fuJcQC66HAg9YYkftvxjRaQOo5958Rgecc=;
        b=o9UlVGas9CIxNUy4TzY1NZ+QQie4JFk3kzGg07FPoNJPuBPJ1XW5/i9dzKRPmB0mC8
         1QTsLyJmMbc51uu12jSadZl5oqJ2EAHfOcEj0KIWSNNXA4UYhgpZQ/e9USSEdnCYTXgN
         XuawxjdmfaKyn3Lsk4XjPH4ZK4YIVRCjQdWN5mgXTwTYr2GUgJS00+GiMtP5bXo128xt
         +PpQnmVplCKLkmEETh6ERF6MQy1NFCUvLdrmq5gUP0agrxyOuD3TiSECJ42IbeIg1oxf
         pQM1BVI3c3pGLP76qWJ/BK8fi70ewjFXRZwdR1t0r/AcGj0NKSi7ANReyb1xB9xOJ4rZ
         ABWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962186; x=1797566986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+15RcpF5fuJcQC66HAg9YYkftvxjRaQOo5958Rgecc=;
        b=gRqGr3MlKCrD+DIYNOo8EWb4jmoqU03TuW2WuDci7+imhm1omW49vCqftNF3L1C4Dd
         F3D0L2GcKE4ZxM4ilVl/90AdFI1AK8lPy5zQaN0+mWj4bDagluVrbK1RqDm4IsOgvvc3
         dviQS4Wn5ayD7nWMPQgX6NMQTDT0eb7Ei8v5vHrSj2UolgKdpSm7pUumoBi9JBxP8ekP
         VWJeHcqDtnp9f6oe9nfH3y/XDVTkOSRq0fzG6iQejC4QA5S5VNEo1xM3HlpysAUh0F7N
         CxciwwqYbYgIX0RVVhfiE+d5P8sfzRL7Y0Z+BcwhOdLPA9uHZoZ0DLXh1rcRfG5mzQyA
         OhOw==
X-Forwarded-Encrypted: i=1; AL+hErFK9WbwM2xKP6dHD1dmedmpkYVX/1Pl2T8U9r6PXKk199O0wMJnJPKNVrSSgXhXT8si65F3cjPYuQI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9e5uPUoZIogyybON4eCp6Xc5CcCYkBVtoaGMTHFoSyBscIB4Fm
	wv/8ekQVJpKTnigqsGsM54h9WyWr0VjXMxcu2UOtV9oXpTRIeZHrgcva
X-Gm-Gg: AZFdTZfcw9mjs9JW2iCgS583/xtCa4dKraoWwC5cpG6lkRchstT8oMge1VIyByZh3Qn
	OZ0Ve0qf4kfAITeMwJ5068aCOGSjN54HLa8nOBNNwY9x2Chtk52D6zVmlufxuOE9CliOp9Ke+Ov
	USXqaA0xdD3GtapfR/5i1W24tfYIH/Ro6O3sOOCNQCm1bYO8RFsiQb7VUR/1HH2bjOaTqHu7f64
	eMkfBtoAPSXxJWEfhQCJinJATAzRz5hN5fxysXm/mQDGWH62KBA7zjFykR2FfiWl8RcXerLhbHv
	UpR1AzUYPfq4ky6LDp61Jb2LmSY9GC8dNBU4P5JphHhgq+rIrSHVKwmCQjwjlbQWke+EX49NJ/s
	mUEWOHHgTQL0DlThqqixDH+0lm+sSt31/Es5eUYnrdPLi3ePRtRu3P6mWg+x1sP8QYzLxU/Um7W
	2ot8IneMGGZbCVrnr0QOjH3waJh9ei123/yrNRCIgGx1ibnGjnn8Scegs+ROYMO0ybdAy2IMIfu
	tC3K508sLaPdsBSIWrgE+qEFIJ1jDe8jz5jDjHY4Dk5qA4f0483X5xVlwWwVBQYnJSolKx1JyC4
	Sdh9vLjCVCdoN5U9RL49tUzBwfUj7/yJNsUe+D7sKgQBj16pFebj7GtXhCY0uRbgnQwi4/Fv8XJ
	lAoubkrWsZ0H+u4uTgHiqHq4e21G161nEt/RCSOFXZUkP5cdbWAqloxezQFF2O6m1y88xlRQzCl
	M=
X-Received: by 2002:a05:6a21:3285:b0:3e2:278c:297a with SMTP id adf61e73a8af0-41f2ea8202fmr1500874637.6.1796962186218;
        Thu, 10 Dec 2026 20:09:46 -0800 (PST)
Received: from localhost.localdomain ([2001:d08:c2:ead1:bb8d:b848:d7b6:f391])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca7ea6sm545534a12.25.2026.12.10.20.09.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:09:45 -0800 (PST)
From: Isaac Furqan <isaacfurqan27@gmail.com>
To: Diogo Sousa <diogogsousa@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Mario Limonciello <superm1@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	David Glushkov <david.glushkov@sntiq.com>,
	linux-pci@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: Disable async suspend for AMD rev 0x62 ACP and HD Audio
Date: Fri, 11 Dec 2026 12:09:35 +0800
Message-ID: <20261211040935.8840-1-isaacfurqan27@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261016135042.44914-1-diogogsousa@gmail.com>
References: <20261016135042.44914-1-diogogsousa@gmail.com>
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

On Fri, 16 Oct 2026 14:50:35 +0100, Diogo Sousa wrote:
> Disable async suspend for both functions, so that the PM core never
> suspends or resumes them at the same time.

Same failure on an HP OMEN 16-ap0xxx (Ryzen 9 8945HX, board 8E35,
ACP 1022:15e2 rev 62 at 07:00.5, HDA 1022:15e3 at 07:00.6, Realtek
ALC245 codec, s2idle only), CachyOS 7.3.8, pm_async=1:

  BIOS F.06, without the patch:  16/16 resumes broke HD Audio
                                 (CORB reset timeout#2, CORBRP = 65535)
  BIOS F.06, with the patch:     0/7 resumes broke it (5 manual, 2 idle
                                 auto-suspends, one of them overnight);
                                 the quirk message is printed for both
                                 functions
  BIOS F.13, without the patch:  3/3 resumes broke it
  BIOS F.13, with the patch:     0/3 resumes broke it

On Mario's BIOS question: F.13 (2026-05-22) is the latest BIOS HP offers
for this model and it doesn't fix it either, so that's a third vendor
on its latest firmware. The patch fixes it on both BIOS versions.

Tested-by: Isaac Furqan <isaacfurqan27@gmail.com>
