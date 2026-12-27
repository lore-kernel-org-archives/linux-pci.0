Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411626;
	b=xMBrdS9rStk2Q4zrZUAtxUgnVeXR6zcsWZZxE0mrjDgI0ZDHK9/ldiPaGXNNWVSI9SZg
	 r3FnxiUUkR7EBOrnxQa8KWkZO5DQdRV3jtUlisGXzK45akIf7lkYjHvRd6UdSfLlS81uX
	 277LJ2wTCmvm+kKLg6d0vyHYVD397uv+ISlU0c9ih1IYzsQRSR/5PpFFBKkITDQmX/Pxu
	 wd0+0Vz4n7a31D0KOURvzZU4AzwCrXhznMrn9m7fPZcwIJdOptxTOKBa2t/PdO/aDQbQn
	 1TI1y+6lMshNQ6y3pU2CoptKmd23w/GV8QIWJBoofXiLJ9L6W3RMSlgMsvRga9KrYsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kkvZg09JreaeZ0pZ3fOKUpkCDcWz8lpFM0VR+cTJcHE=;
	b=0w2f8vREShNV6Tg/ljIf2Yl41XiunoTV/o548ME56BWN8pLek7OaZvVOU9tulSytM1dD
	 uSZm7+KRNdznvGQAcwIaTNV4fneNhIC0+PnN3dbTmyPU3PvORxOO4LAS/uLjj/0i/rR9P
	 ue8ucBkTNSQrDKQkBRNaxwl0RVk2nDl49lqS0ekcjn7t03En4ShRDYu9+0bn7PUcbjxx+
	 MrVp/m0AmWBWXGel29FxF3clPPo503bmKoyTaZg6jKpDnAi/WSJEhdQjzk3PHaeo/VLdD
	 zW+2XsYROJg7iwp3e9UQx6lUXX2KAnzNaWZ91L7X4wABJPP+rrf80YQaI55cjtGLObA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oYUX3yZ/";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B6E606A31F
	for <linux-pci@vger.kernel.org>; Sun, 27 Dec 2026 22:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYUX3yZ/
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so44623665e9.0
        for <linux-pci@vger.kernel.org>; Sun, 27 Dec 2026 14:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411625; x=1799016425; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kkvZg09JreaeZ0pZ3fOKUpkCDcWz8lpFM0VR+cTJcHE=;
        b=oYUX3yZ/UIt18Dp8Z0pDUaugXFXte/Wjk4XrjFKXLntPZaI2gK2Ru+cHgDBrGPiuCg
         bNfsFbIsQ/x5pY2tBUQV3mpePBpgomezTMTg+9ahifnCknBLInnmVX79Uum6fPpNfJoB
         xKgnoY+Hme4yYfloBhsUsUK837JncICMEhozwQUBAv1Di341fQ+42ww12Nq6ouqVP8Z0
         FAzwveDaKIf+JcKZ/u8dIYYpKX9qfwlFU5sDTEIaaG15RImYwWrUKfZxin8aDJQpmdcb
         h4m5jAv5VGUiBZs4xrxRxzK0uVxr9aoKSbBSCFJGGgAYzM7Xn1KmrcNcs1V0B4ifP64W
         kDug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411625; x=1799016425;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkvZg09JreaeZ0pZ3fOKUpkCDcWz8lpFM0VR+cTJcHE=;
        b=ruhP6ssxAT+BMNNeGKsIGsss2KZ8hZ9yUhFQ/XIpvoB7lHBXLy/QkjyInhVQBnnYeg
         ZhoOaSxLS18VR1lsqqn9z+XXcckCJBbzg794qAWPlwEng2G5l5ID6oeG2yxQyhWhIFYi
         fe+U1mFID4lMmKP6MS6C+QRHXvGna6qIGenmm1/epfpSyWbjc4i9cCVm2oNKWcDIk2+w
         zdKtuasNKATqPRX//FYEH804MrqAYPIbs+3xKxG7Djfm1znLlF7MlAqqgS5JPv6DFYu7
         EZr9M/I7f9MPTObHFMUm1r5E0BlB7US8Yi0cucj2Fv0U7bYKE0dqq8cK843sds5mOs2O
         SnhA==
X-Forwarded-Encrypted: i=1; AL+hErF7Nq+Od0r5b/QAfQGBiHzcA/dDLhvAgo/KcHJhyvqDzL3X4w5llMSsyV/kyC97zFxAO/K1pVehioE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqpNN7c+TdKgF5f6zNz4ZFK+9HMb8zYCjou3RJ6MPeO+HRlJpm
	rTyfh/H1xVoQq2b3AsVz4Wd6gDfGFYuRb6gRic5D1PddmiEiTs+BvaJE
X-Gm-Gg: AZFdTZczsbvF0vAbqXmYCe1XNRsdTsTmtkQmZnRiZuwnWbbovRdGmnnsOmEiOE343NB
	/A4yAhR4fxLH3zz1lm3VxqS3jTYBWA1jdYpsIgR8pOQQJGE/oLXPzaXZdX9WkNDWbHHGF1sNoG+
	S7Dai+8givJQrL2m9Vqi7COhHesrvCxAXXwrYsQgtey4GYSiy6hJgJE5AFll00gujIgIRT1f4Ma
	dh7dhZrR8+Hs9BUOx0FzUfGUpy2WtapTNnJYsMk8A+dfyupk3G05zSgHVFP5f84uWy17OJZfidO
	tvohfASycOZoJ38rlLS5seaCFIhqOiSugRp34UaO4gt+rteTxov/68aTHFsjQhku/NGXPxax7Jb
	oVR5eazxMZ9iWhevIfQgaj4eSJqxDOGsskdIklK++/JPpIdgqyo8kuXVwluSIQaJ6yfLxsYisIX
	J+PywRjQ92A3k/+6YOKeRfHdFh6ge2xBA2U90JGFHxKOekq5J9qLcCHhCD5ErBIOP1WuEsmP0kE
	2DlUZX5JDWqldkzD7UijLwIB9bTNC1clQbboFIeEgmIUWoV9a+/Pf5DiaB0Z1N5RIVy3iZdlQkn
	J6VKls8RyHhP29rnkgXABfnJoh7kSQ+BhvigyFmLBfqX3yyPFX2+VLZCboKhqgWUHcmDvVeW8KR
	HQrQZL/Xslc7TofkDObAeGLopD7T8wWkeFzxMqO7sQDT2aOLpRHI4w40qbPvKNkvVNCcdZAFzCu
	IgpXQBv/qkXOdXjrl1JirXgUTHt96Sew==
X-Received: by 2002:a05:600d:650f:10b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bdcf85c5f1mr185787725e9.1.1798411624557;
        Sun, 27 Dec 2026 14:47:04 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:47:04 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH 0/7] PCI: rzg3s-host: Hardware init, link-up, and MSI fixes
Date: Sun, 27 Dec 2026 22:46:51 +0000
Message-ID: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Hi all,

This series fixes missing initialization steps, link-up handling, and
MSI scaling in the Renesas RZ/G3S PCIe host driver:
 - Patches 1-4 and 6 apply required RZ/G3E and RZ/V2H(P) equalization
and PHY settings (EQ_AUTONOMOUS, 8.0 GT/s LEQCTL presets, RZ/G3E
XCFGD10, and the 250000 PCLK RxEval wait time).
 - Patch 5 waits for STATE_VC0_NEGOTIATION_PENDING alongside DL_Down
Status before issuing config requests at link up.
 - Patch 7 enables all 16 MSI receive groups on RZ/G3E and RZ/V2H(P)
(512 MSIs) while polling only groups with active allocations.

Cheers,
Prabhakar

Lad Prabhakar (7):
  PCI: rzg3s-host: Enable autonomous equalization
  PCI: rzg3s-host: Add LEQCTL configuration support for RZ/V2H(P) SoC
  PCI: rzg3s-host: Add RZ/G3E LEQCTL configuration
  PCI: rzg3s-host: Configure RZ/G3E XCFGD10 register
  PCI: rzg3s-host: Wait for VC0 flow control initialization at link up
  PCI: rzg3s-host: Program equalization RxEval wait time
  PCI: rzg3s-host: Support multiple MSI receive register groups

 drivers/pci/controller/pcie-rzg3s-host.c | 264 +++++++++++++++++++----
 1 file changed, 217 insertions(+), 47 deletions(-)


base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.56.1

