Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876958;
	b=nDKyHHxQTuoUZ5CRRgWgRMvOE2gggSZnHRZXfYbo5htknub8+I1FkpLDZfZEDRTomyp4
	 ccspuaASDJ2BjMiVd+xEJ/Oz5hfqW9yEFMsOMsDljSCG5SYCeHA7eycv2GWTEH1A6ss42
	 7WVREAAprkm6cL14p5uoDW08yvLff2eUwQJMhaoPpnTLMsjS9JM5cPeI1xf+drxm5BXLb
	 K9wFF9xOLuP91iEohuqUzkN7oKLDq0fsTplDRw16gcjG/l+4yxqR3k44OWYsOI/N8GXWh
	 o0Xl24ijxTEKcd7xbJqLeTldyKwOO+EQQ4woVv2v3Xks4dMzkFXN/bzhHQxM2QBmWXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=9tzuCbKxrvPix5vTrR/KtTcsbCFKgqHiXbE1qMU85zc=;
	b=VmgM10XtuGelPKvQKOlrFYMpIyHFu4rb7G3gicNudsSIcNMdVOu+pyyk/cPcTSOIHakK
	 V4uNxQ3cWsj5Z377l2KW5pl7lpOT7Wrlz+tH+ATwlEe5WwpBczzSiI2ByGN2yCH1S88Bq
	 E1gcpl1cdJ8iLczuHqZ6OmSh8QMf1+y4U4rqcno7DAbA+4Gi1vWzfyhN7ZgxCWWdNjoPr
	 DTTjfD7DOIBusmmBpAMCj6chNo3dtqBI3rV+G+Y+XuqKcp60pGchMoZb3O3xPrtn1wLAm
	 pBIqBTVao3WeUTEe/jG10bJW3EXCWJcjHOZwwWhakCoDlTpV8UZM8Wxrjg9QzM8B7RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qMyuAiQJ;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06E3606A68F
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 18:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A06E3606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qMyuAiQJ
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f52b177bb7so315335ad.3
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 10:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797876957; x=1798481757; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9tzuCbKxrvPix5vTrR/KtTcsbCFKgqHiXbE1qMU85zc=;
        b=qMyuAiQJqQ/0n/61UF3FSGyCnirAAy3qwISlV5aHCbJqVt3nlE6HC1sCTSkzpdnUth
         AIMYUBZpWeuFAAwbaxIui8nOMI22G2mK+076KQ9/d5JaDFJzyfPOFAr0DIzoVVMrRcMR
         QKvFK0N3+XvIZu0LjeEe/ot75VqnHVKc5EmI9z4Yla0gU+McPRsiTJA1fZCRbyrTQYKo
         wZV5SU2cR7QPoEphsCTBlWEmpJ9U3dzePpoLf5UWnu/fZk/SN+QoaCuVBMDfwb6s5Pw5
         GnZmToUGBEA6abvC+Nbag9xWE5WzzFZSlzR8JM+ufkE5f/H84p5n50Nor324taQcBC8i
         SBYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876957; x=1798481757;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9tzuCbKxrvPix5vTrR/KtTcsbCFKgqHiXbE1qMU85zc=;
        b=csERRw2IFukVquSfyBUbWHjQ/pTkrF33GGizEMrAqQw/HsVcs7Lrl1aK5GQhav/mRj
         5v1mwpAXvBChbVnRB+HaP1zll3QDAtLX6tMjFFvZN0rl7xxK6Xrmb+0to3pOxkUsEbKG
         0FPTrskhgsRzEdDB2WE3OSf2qe+TsPCt6U524Sp1Px8dKA3lEC1CZbNZF/vzgmLTLQgd
         jrBaDXk7HbM1q9v8oizFwW34gWio05Ab94OyhYLIuaTBwDIIxn+FPJ2aa2dtb7Ktz8Mq
         W9D/JqjLscwkPYW/G/AltK7RxFs2lnBVZOyk2sG1F4mlBZI2ww/tub+SBCTgbeduNiZW
         5b2Q==
X-Forwarded-Encrypted: i=1; AL+hErEH89UaUc+QeddLMHZCyo2CnqaiD8FsQlNsMd0PE9zwqoh7WKE4AZCIackbTbW0e5wy8pLCu1/oN3A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZt6uJ0kyRJpZUKmcC6Sl2LfoPF8DRRDuJj997c9nv3Lj6B5Iw
	6hkcAD9NZkDyYXjm7dUA8n9O7KNwvlWuZZJn33u/8VzDtCbbXBEaRgfWNrOrkmI1SUFw6glgwJW
	Z2XfQV6N/LT0O3a7ox4TnQbPZN9RB8PJ2Tw==
X-Received: from plcd21.prod.google.com ([2002:a17:903:2095:b0:2ef:d0d7:afa3])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:e5d1:b0:2f7:1d93:623a with SMTP id d9443c01a7336-2f71d9364e3mr40269155ad.52.1797876956638;
 Mon, 21 Dec 2026 10:15:56 -0800 (PST)
Date: Mon, 21 Dec 2026 18:15:56 +0000
In-Reply-To: <aykx_aivwtDUmmo9@debian>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-portdrv-keep-bus-master-v1-1-e0976e2cd391@oss.qualcomm.com>
 <20261217181840.1216631-1-rathodpriyank@google.com> <aykx_aivwtDUmmo9@debian>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221181556.503462-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/portdrv: Don't clear bus mastering enabled before probe
From: Priyank Rathod <rathodpriyank@google.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Lokanadha M R <lokanadha.r@oss.qualcomm.com>, Bjorn Helgaas <bhelgaas@google.com>, 
	Lukas Wunner <lukas@wunner.de>, Brian Norris <briannorris@chromium.org>, linux-pci@vger.kernel.org, 
	venkata.kakani@oss.qualcomm.com, ganapatrao.kulkarni@oss.qualcomm.com, 
	trilok.soni@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"

Hey Mani,

On Mon, 21 Dec 2026 19:36:56 +0530, Manivannan Sadhasivam wrote:
> This is what Sashiko already reported. I presume that you are also posting the
> LLM generated review. There is no problem with that, but please do not repost
> what Sashiko already reported, as it adds no value.

Fair point -- while an LLM helps, human review isn't skipped in this or
any patch. I was mainly echoing Sashiko's finding to stress that the
bug also needs a fix (alongside deferring pci_set_master() until after
pcie_init_service_irqs()), which I can skip repeating going forward.

That said, if LLM-assisted review itself isn't needed or should be kept
minimal, it raises the question of what the point is of having Sashiko
here at all -- though I understand not wanting duplicate replies to what
it already flagged.

Thanks,
Priyank
