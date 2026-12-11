Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978858;
	b=RpfnXc162kISJBvc8lkbHNGOlJlgkOExfoJBcxZeQ34wV77sUrhC7U/DAFUAB26lwsZJ
	 vwrQGFMpXowkA06+XE+tqaH02wHPtKRnE51wPE/BjudWvIp6/0QWd77Vq1ewAHSKFbpLI
	 7hYPeTd1TWXZzY2Q+n+shCE0VovEBxwvTb+tf1vGFA2ojqmoKKcT95o5r9XuojFEbD3lV
	 YrdjFlB9TqHkFiAKzUmgARGNdcyHp22s6LMpw7i0a9L10gMKHdBDKlT+qAU6e9e5XqApG
	 4xE6sluyBF/t9OGDvGUCMXQRQHvx+103Tv+ToitjbnmjNMwNkBykr8G2i+CaKBqF1oQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=88Cppywqcjbf2A5kMM2LowJL/aHkl8CGJC+y4o6TB2E=;
	b=aY9g+mVgNd+wO+EbOs78wDzamICNXZR1RO5xIKe6IUC8OcGcCkcBA7q9IfSftSOZKZ8I
	 N02f02ftEosYmQmae1yPgx89WO/pEU5NnA8rzY3k5s7PnhykVwbyofN2HWyf6/ZlNiWya
	 nHPmTmUur8FRmKBAKP2A5EkC3z6dkmzo/6YhMZa8TnX9P5ZfMHPmDbBS2EbxIoiGFFHN7
	 alpQWswV5n6FUNHnZYMorInPX8r9DqG2coKK5FF9gZhQowD5tDPGHihacn8MLJYumQxsA
	 D6BA/xQ+IUAR47IsUY5LMCB7OJTYt1gXSLZ0HnP6HpoCTRbJ3MXN8L70W7gH4Dnc3wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIfTEoZh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD4A606A681
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 08:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD4A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIfTEoZh
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d07494b0so4363227b3.0
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 00:47:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796978857; cv=none;
        d=google.com; s=arc-20260327;
        b=Xeskfg+IdgkcdzVZLWYN5LRjLV8GU8U4XUIF5YWRGZpmMm2LUw1GADyR6jmXM1oP2v
         MBO7zGT0qlFDqsygayc2uKH6s6Ug5aAsvo1ycbrVLx5f53dK/H5uedYip83h3KtXOmd4
         Zu0vMFQl1nFGw+eBIwsroB72kdMJkfZy7KZAugXYGjuTNaD+jXI0glUOA6bwL2+h3gQo
         tCe3PATmoQQyi4NKBYFL0WwoXU8MiWlZhfIdVBhWB/5yXHtNonM9/pRBucAeZtu1jhVi
         soAlK4XSj2cSjHSmbHyxhsyn2e8hXclzugqI8795TGAHXJCQ7gzwk8h/YnRIWlY2LBG/
         ikZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=88Cppywqcjbf2A5kMM2LowJL/aHkl8CGJC+y4o6TB2E=;
        fh=emrefroO9jwa7ADVazhNFEtO4UAA/Xszaz91zmS4kGo=;
        b=d4Ll6mS1Td7TRsTteGVeC3wvA2jMaoI4oniIUHAGLwpDWpiToa1Jj2vQvVbWBQH6Ld
         tyGaJa/V0ZBAlwK4c9hn4dHvp/auGeLhLk1IWZwIRTLkwh4d773MrqzomxaJAcQlosXY
         5IlRZAplRPRPDGWta3slDDDwanyY6xpm106STAydgbJRI1kpYQuNEEAVGVxJNLm5LgAG
         4zSy7ZNYQ+Opm0xiF7UE7epXDc/sC5FyDd/UMymrs6++j4cMdhIrzidimCXfYYLCvDUX
         5t6N1nNrHvyhwW57k3vD1Y6bR5PYKlBFahud9NjsBiuYMhk2F3YJhL2bbE5ZcQ5pPBye
         3B1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796978857; x=1797583657; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88Cppywqcjbf2A5kMM2LowJL/aHkl8CGJC+y4o6TB2E=;
        b=JIfTEoZhkvU5O6y653BNVEaSWsUmyrrNaV4pL+c6u/sKBBYA7D+BeXS1mFxKjJyJa6
         LrT9DEDcZHdM3/My2d52exc6bDNBjG8afIFcJy17qBK06fNAfyc6RUhLbT/IEUcGgVBc
         Gr1KnUGBhUcApUGet7RliR9yYu/gXb4RlV/Tsss1EUfChfGlin2bEAh8ovsZpp9X0FrD
         0KW7skkW0YYNgT7ztTECaLexoSkc7fxWvmQ9BYdi/vNAwqc9rCnZTcgC84jB2jBwR1aS
         vLrMclKiwhMpdGAqgfSnoElxHVTqvsMHdO+ws4CG9kuv2J/2gemOhJA211V0/Z8Cc1fy
         /ZQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978857; x=1797583657;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=88Cppywqcjbf2A5kMM2LowJL/aHkl8CGJC+y4o6TB2E=;
        b=q41PO27KJjLrdeyVkwVnOu5obF6EZ3D/bTGmX3T8B8epv+jIKpNs3rHsJuGKMhglWo
         X5T69Eglj3p/Mgh2uz+kc8yrGieeSe6pdiLq3wzzdrojoszjbnpjXhsq+1knwzRRJ044
         ERy5SdrkTDasLIRGM1Y9qXPEIH6yyITzL5uFJw+/I6i6PgP+UwhMb9Zum1487cYpgdCe
         d0LXUgNTgvzlS0S4rLpu2gTHNdfWWSOEOFE41ZazxAynjXOGZiEqr1ytXTXVzG1Q/UB8
         c1jwcLLW0ibRlw0oCd87GfCCLf3ixGVI3aycYp+hGlBA+qm74MpdbJaySV44oB/rKGYk
         dAgQ==
X-Forwarded-Encrypted: i=1; AL+hErEAWK2Iuvp02omKVs+3ghMUNwyUbXX4mxsHWu63bvwMzzg/nQX0EBXlgUOAbYxzoqGkAPyGimk4U0o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/omlYEl8HEHwlVpKI3gfQGUjSY/UO+HnK77pmfQTjIgF2C8bD
	zoOsrxlkuggxub27Y+KsWDzhrU2P8+Py+8eLcZyyaYDGblbc0PRPs4smQugNFkCP40B+Awg+2mq
	QxkltJEn0ZfOavk4/pl3wcKSjvMYUa9U=
X-Gm-Gg: AZFdTZeCtP5zgGQFPhPd7s2NL0huSz8kEiVEQAfKQFhXo1zLHjfehOti2OpjdhmNZEO
	A57qAOBq/0hGzReZ6PgoDGLBjhSbWBgTQiOHmOSOFD/vyfru+b9oA6mKNooIktz6zUIbWNAfhjW
	7Oesx3OU5C+G+cdPM2ydrsXh4Wg5Tqk1hYBBD1xmvppCLEBfHs8iFNFk30+Hlm4EicnyyfnkQ+4
	U+Jq1JPPjwrTCb3PwAQFe01+yDmgRrlHjEe8N112//r2Z4fsYIq795ejw2GoHilZziVXDY7dgEP
	KEXq9WYqOTVNUc3L58P5WiHLQZ8Xag6ygEsCswTD41gYkRGGBfjHZpsOOccIdgC6UDd8vpe4o80
	p93F8l/iy7/7f8G50qTqEIzqOMYx7VRDQaQ==
X-Received: by 2002:a05:690e:1686:b0:67e:5e9:b390 with SMTP id
 956f58d0204a3-680551dcd9fmr545714d50.31.1796978857233; Fri, 11 Dec 2026
 00:47:37 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 11 Dec 2026 00:47:36 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <082900f0-c203-489f-b57e-ff26d8afd6e7@gmail.com>
References: <082900f0-c203-489f-b57e-ff26d8afd6e7@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 00:47:36 -0800
X-Gm-Features: Aa3M54pYEC-zIWoI94gBtQ26PW79ztJT4FXqnV4UdgOwWrmXZT27xwI-06FpNLw
Message-ID: <CA+gYdc3pFtVdnJA3kh8RFGDhFGJENctx6eSjL_fZ3zknFgy4zQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC is wired
To: Diogo Sousa <diogogsousa@gmail.com>
Cc: Vijendar Mukunda <vijendar.mukunda@amd.com>, Mario Limonciello <superm1@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, David Glushkov <david.glushkov@sntiq.com>, 
	Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Diogo,

Thanks for the analysis.  It explains a data point I could not account for
before, and I can confirm it on the MECHREVO JIAOLONG.

I ran a controlled pair on the same boot, with the stock (unmodified)
driver bound in both cases, so acp6x_init() and acp6x_deinit() ran and
gated the shared clock on every suspend:

  pm_async=0, two s2idle cycles: no CORB errors
  pm_async=1, two s2idle cycles: "CORB reset timeout#2" on the first cycle

The only variable is whether ACP and HDA resume in parallel.  That rules
out the clock gating alone as the trigger and matches the _PS0 race you
describe.

This board's firmware has the same shape: SSDT24 contains
_SB.PCI0.GP17.AZAL and _SB.PCI0.GP17.ACP_, methods M276/M277/M278/M279
and M27A-M27E, plus the "Wait mmRSMU_PGFSM_STATUS_ACP status timeout"
strings that M276 executes before the flag check.

So I support the PCI quirk.  It covers the DMIC-list boards this series
cannot reach (HP OMEN 16-ap0xxx, MSI Raider A18 HX A9WJG), and the two
changes do not conflict.

The report about blacklisting causing hard power-offs matters for patch 4.
I will rework the series so it no longer claims to fix the CORB regression:
the rationale is only that a function with no consumer should not be
initialized, and the CORB fix belongs to the quirk.  If unbinding is
unsafe on some boards, patch 4 should be dropped rather than kept as a
workaround.

Thanks,
MuXian
