Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618484;
	b=EOsG3q/N/tGA3uRLDIef99VVgb+MYIwGu/YjBF1UXrRYAMwwaKctpRo6UAzN13hxck+O
	 uXzFtmw7jFw9ci/RzntUWnkBIaog3pQQ6odjh3iD3wnW5DH7rDRccyEk5vYzlIYhY2jry
	 T0vezwBo8rkWOAg+AhQQiXr0oQ6YQ99PZqt2N+tDkYRC6H9DbeXI/d6dhd6CoRaFIylF5
	 +dZwpuaKBUYZ9kuMsPNnrZPR8q/HNFy9z5XAiDH2YZO6THMrgzWGLzS01ywErNZbe8fHT
	 lyyjGXdxIF3eNxcmup+H8PlGKT86RMXIzCfrjzFtHLbztZrZIBfXMRwmk6hdIlR1oBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=nBbMBVh9f6d6mdeJ89OhHPVj5z/0cQ0Th2+6IPay0KI=;
	b=ZEEY+jCbOiSR9FRsGV4msQs+enVdacG9hF/OYxhrU1z9qELxGeT4yruo7/1aXU2gK2iX
	 tJYw6Pcmw1fggqC2/r9SLOYnfnZsyJmA4hAY/h+PT7oRHjYG196vCeu425fGYtSgqSzgK
	 rjh75tRc/ITW/EDOonDQGSfz/njGE8jBoPEf0maNusnZMrRCIWK6Qnt10RUQKl1f2xp0i
	 5XvoPfmf8annNyVAVz0mByJ6TrntrVmJvfGVyXRZzoSiCmjuWI7hhdQYR91x8IznN1ChL
	 qeyGvRyscWy5Q+btLwN8PBeOocVeGv3YtoRlPaa+ZPRZwl2V4YNNPM0oN0GYlhXwdtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UP36HOPX;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C6D606A33C
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 18:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C6D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UP36HOPX
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so1711761a12.1
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 10:28:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797618483; x=1798223283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nBbMBVh9f6d6mdeJ89OhHPVj5z/0cQ0Th2+6IPay0KI=;
        b=UP36HOPXLPJqMxJNW521F2pNkTkDLiI4Cx+OgRSIB1xUBrG5m+6gEvtr94kHBxUcoZ
         bBZ+h16DMXXcniN/x8bYsd+Q4qHn4+KQiTMG4SgUMf3zNgR6tbGYIOWb2gFCNFpvjvrU
         vnF/9hf9cclyE7gxwzt3bY9LZHlglmMfbe8xkjpbI3S9lZl1IpDdCGHeOvjOVzyQA6YD
         O+jmInmCNADeG7HKpnDwfAPVei6gqx1bcrGoMDQxYH0diAlSKkqEuSKH+hgTDCaDdTHC
         lFtFERhvBq60I7ZgXR12HPrbGlOXd+Cys2ZF2p5ylmPuiW1B8mAfgbkGtkZOSTDDrTFG
         dXkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618483; x=1798223283;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nBbMBVh9f6d6mdeJ89OhHPVj5z/0cQ0Th2+6IPay0KI=;
        b=nmJxoVk5xs2trQfoJu4DRszHX4/6Jwwf8WzE/37GT5YcFyyDdX5IlEt0G/dfNx98FD
         AM8S8qYdGRhBTMV0UARmSP0HcO8gZUY1dasq0S6HojTxWonN+0JN3U4W87wNiGDrj5Xt
         zUFQdYEHEbmUtWvbA9t1h1g0z6lgOV2+JF8N1nn36hr7gx0bCANVO2l6/qHfWWWuP1tK
         LiwMy9G8/8sF4YoivhTr5WI8TpC/dqDz+bHfxs2IM3I7K3OOWoZiX0Q+PGK9B9JTo5TL
         rCyH+5P0czprsPDF76YcS9aKPx59ETF2hOgDx8nbtvAGChtWS8RwyxrQT0dE0aQwCLuA
         A3rg==
X-Forwarded-Encrypted: i=1; AL+hErHv23kGS2fyNO2d9p2YViIgBiMdUmBfBW9AtIsR1vtlmSEiGwzPYEY/yPBoNU1kdfVB97QhrtNMKoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTrEtRcJmz/dsvDMh5O0ezUY5sr5/At4Kuw6fvhuuZI567lDVy
	CRPefVdujr9VDliLNnUaOrOWSss3rPkgTjtWTNO+u29NSPqRcTd1pEds5Ey0+DtqcfiNeNPBT/X
	Oto/XtmvZp/B1k52k6/H2Gv7JBGMKXuiHkg==
X-Received: from pgbdi12.prod.google.com ([2002:a05:6a02:c0c:b0:ce1:76b5:520a])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6372:4593:b0:424:2b5a:92ba with SMTP id adf61e73a8af0-429e59f60f6mr6636642637.8.1797618483466;
 Fri, 18 Dec 2026 10:28:03 -0800 (PST)
Date: Fri, 18 Dec 2026 18:28:02 +0000
In-Reply-To: <uFWey4yJZErleDBt5kv-VaAXGQYiYvYPGOs6YNOlyXniqE8kigmWB5qwl3N3byUXY2nuTvOjIGF99fPw4FKrwZ1hX5HpAKDK7DWLlFN2E5Y=@proton.me>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <uFWey4yJZErleDBt5kv-VaAXGQYiYvYPGOs6YNOlyXniqE8kigmWB5qwl3N3byUXY2nuTvOjIGF99fPw4FKrwZ1hX5HpAKDK7DWLlFN2E5Y=@proton.me>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218182802.2255012-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI: apple: release MSI parent OF node after parsing ranges
From: Priyank Rathod <rathodpriyank@google.com>
To: Minwoo Choi <binast.c@proton.me>
Cc: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Minwoo,

Echoing Sashiko's note =E2=80=94 of_phandle_args_to_fwspec() only copies th=
e
fwnode pointer without taking a reference, so dropping args.np before
irq_find_matching_fwspec() leaves pcie->fwspec.fwnode unreferenced
across devm_bitmap_zalloc() and domain matching.

Holding args.np with `struct device_node *np __free(device_node) =3D
args.np;` until apple_msi_init() returns would also cleanly cover the
devm_bitmap_zalloc() / !info.parent / msi_create_parent_irq_domain()
error paths (and you'll want to rebase onto pci/next if needed).

Thanks,
Priyank
