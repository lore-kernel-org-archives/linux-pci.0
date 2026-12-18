Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618483;
	b=iK8BTiSfGjDNaQ5udrbQeyUyMkDoYrtPVAplrAj3yPf4n3554JAh6SXymH2a75SIlD1o
	 9g1W0js3a4ivNMD4bmLrTBpkFtsyPVjV/7X9+s+MWBIcw8lDElQQDX/VgHbrQfPq2KFrQ
	 aZmyzhrzYR7rhcIz8HSHaTAi7SFlX3oEq46llsydHA82+Ls7KnHk66YJdPc40E4ma+7OE
	 g6zr2JWgG56Elt7DHFHvZSNsQMxupdm9aNiVkfmK892c1lTCgwxpuLU1tbm1zzuNynqEH
	 1xK2cv0fy0wTyvZv2VxhafMyLMtF4uox4ANA0CkJyGJcYpHh3YcSkeowTdrhTldHKVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=/Hi9bvsV98XBM81S45Q0Pmzj7H3c3Midv+717dBlcPk=;
	b=AH87cky+OK48yzY9Yxx6BDhpk+Z8aEI+kIldWhRy9++5EXZ0Ptxgo5t2A9WD+stjfNw5
	 2DphMBe3KKS8KeN2RgJlbTuygTQIxFgHSwAE6yt4+FBXKy/9CAK03OBakl0q0AGdC1s42
	 BGBBaI5eM7zW2kLBqRafcIgzBaKsYQwYNl67EQ943aTn/6RrufvpBGSwbl9wlnowDTMTF
	 Q/1rV5EF75m+4etx2cOFbx8PBWY523wEyz2+q0lub18P1fNif1/+nkrevhG+uk6O/l5rj
	 +Yw5Riih+E3vYphvR4WVlwBfXhPyb9vZhr6hr6MpgUrX6QUCwiVjyI80nrkvTD9H99Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gkboukFN;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0486A606A688
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 18:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0486A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gkboukFN
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso2066208a91.2
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 10:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797618482; x=1798223282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/Hi9bvsV98XBM81S45Q0Pmzj7H3c3Midv+717dBlcPk=;
        b=gkboukFNMCbDoMeUVtzfBL6XE6cfDwgQk6ND1arbS6asgNzkHUOTxXJEL3hDROqJiC
         g7t8v5QjdB4MgFA/xza7RLnpWmPpFCl7vJagBSZ2BUWUue62VjXv+vlA8BRkZ2CIjxSQ
         ljMzV4n9M2mPSZ/iqoBkcFimCJm8EfomvdwO2jZRkLVkKbQXzsrKYC9Uc6VTFBDOYxL8
         QcJyyPZZlv2tqMNegiuoNh/vR1+X8Spt+Yt6l/G68LBSyhc5Y55vR2aGaXo9CN0iw19Y
         HmHsqwxPW6wPBX1JBYujCJ20CkBSbiwJ1DqnSniBY6Ag2b/V96hnNBhKiVV4bY6d+ljD
         ykIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618482; x=1798223282;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Hi9bvsV98XBM81S45Q0Pmzj7H3c3Midv+717dBlcPk=;
        b=WpH3HjqXxdwjWNMmzExDtmOX5J3hhVrtzi+007XJMvN5h6saVSXwbSd9KFVANE5jmX
         nM0Lyhmgtp4RC30Wehx1PPh7wjaTk4942Zz7UJCsdofxx0otUIdDfo1ReXIZKV3d0SqM
         1GwcCC0hhOyvOnR4d73jgAdJQ7AXNvlqNnPnE4rXh/JDdNkV0BtalPfWj2N28h6nCNcU
         3ahRrRFe3ff16lmBhuR9jdZ31rh0aM8e9tnbbxOhzl/vAM1URhzEzm1iybGLgdb5MOOL
         MI73lUemBsf5RPH5MmGJMeYDT2LWPpogbZHpzy8bdO9plVYD2D9ox37C2qXXs56VvB1C
         e76w==
X-Forwarded-Encrypted: i=1; AL+hErEp9WDiMI2m0uyW644cH6hO7jLaB7k66Z7YWkOUU8wTn5B4Cqdyi3Xnqjn25oZ2HAvGOo5SgmK3958=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLqpOQ6QCKwJlMgpy2x2rM02BxM9gGjz0v4kw5FZJqAodNOadu
	h8cSA7G7f/RBMs8TnI2gZtG2/eKzFQvn4yM1CdbOeayN6pgLHvEub75aofrNKjO4DyHkmOSFhuw
	nvtfq40lFAIs77zCyd3P9CX4F88apxUTDww==
X-Received: from pjgw19.prod.google.com ([2002:a17:90a:4613:b0:3b5:ce85:7e6c])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:580f:b0:3b8:cfa8:7102 with SMTP id 98e67ed59e1d1-3b97029eba8mr4202507a91.42.1797618482089;
 Fri, 18 Dec 2026 10:28:02 -0800 (PST)
Date: Fri, 18 Dec 2026 18:28:01 +0000
In-Reply-To: <20261218031834.2719139-3-yyh94306@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218031834.2719139-1-yyh94306@gmail.com> <20261218031834.2719139-3-yyh94306@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218182801.2254782-1-rathodpriyank@google.com>
Subject: Re: [PATCH 2/2] PCI: mediatek-gen3: Clarify DT max-link-speed handling
From: Priyank Rathod <rathodpriyank@google.com>
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, linux-pci@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, Hans Zhang <18255117159@163.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Yanghan,

Two minor points on patch 2/2:

- If a DT sets max-link-speed to an invalid value or higher than
  `max_speed` (excluding -EINVAL when absent), it's currently ignored
  silently =E2=80=94 a dev_warn() there would help catch broken DTs.
- When `dt_speed =3D=3D max_speed`, setting `pcie->max_link_speed =3D dt_sp=
eed`
  reprograms PCIE_SETTING_REG and LNKCTL2 even though hardware defaults
  already match; leaving `pcie->max_link_speed` at 0 when `dt_speed >=3D
  max_speed` matches the "0 for hardware defaults" doc comment from
  patch 1/2.

Thanks,
Priyank
