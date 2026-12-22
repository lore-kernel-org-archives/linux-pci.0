Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797916325;
	b=Pd9XSKBcRqVq5YEM5DMlNmIFc8pBL5Vf50jo6Yunc9N1KePBmjd9jelHRnMmOXH2jf8c
	 8uTYVWBCZwS0Px+DsWbxF/9c7qovdruwISgXOaxPQ0NxnOFOc8zD/JK/RUYZqLv4hN2r/
	 +QRI3IBkCCmqKS8MVYp5O+LbpviJyoAWk47Bj2TiJxfbSj6A5rJ1TQDJDxMTk4lzFEoQz
	 xmoopHIvneiFzh9jrlGMs5OXzVtLp5bmWiLGOJcW7q2uz9YNa2I+m5DzFiVxGpq6k8te6
	 hTZAs9k3bKWn6Pw3zPr3XkHpYcl+4Rev7ZUdVf6Z6wgRxnw/rUxXXGaJxSzP0pnFHiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916325;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=osARRKJyJHitHiE1PjeFlOSEihtp0O0dMfazvn+SE8g=;
	b=E2h9WnpfzQ6sCxSFMffGqfen/C6wueLMCOPPe8LKCV9eUR1ebT7jbbz2CyGXtsv4dttE
	 i7OSHn5jTNY1mBVqPfIqX3E/x/RDaSGVyl4QrxGRBEvbAoA2Gardt6bj4vLUgGXVu1NY8
	 8gJftQKxVtsTHs8gbVSEyKAw3LtNHFa5jtxS2SmMGHkRDXME6w6IuMZqgAO2rlTD/OSfz
	 Pw+WEWHgZhGoynnb3OdshOevQ4VZKwNiEURXLiAxtxBL+ME7e9BNUFSVIK60dZTzmSqWi
	 YpFkgjTuO/09OkH6M5LtCtIc13Hs/JYDCsZltz5gItx/cXdkcu/ZALtbXsIvwSl45rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FWdZft/d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D57606A334
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 05:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWdZft/d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B8971F000D9;
	Tue, 22 Dec 2026 05:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797916325;
	bh=osARRKJyJHitHiE1PjeFlOSEihtp0O0dMfazvn+SE8g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FWdZft/dnfjJH0FBCR421S1/ymVWOflqdKuSMMwLuNyt03rbtht4cVh1GPXC/ICJh
	 Q7HsPO0K2MdVRrC/SvKMr0fR2DxtSXHod0GmMV1CnRvAe4+ABmUA6KPures2z1Vze5
	 HnE65yrrl3NxEYxCNLM/aPXNNtb0JldkAIjdmU5Rs/y2AsUCVkX8fgyU2QzLfENL1U
	 Ryi+s6pO7yQm9ckUck08aW6DiwngbvdcJ2klgxCkd/9ztHz1RrB3mnu+t2X/jfCSPJ
	 NiyauhxaHnHcNwh8MSHQHN7CPGSEKRMIAICHXOjcVfah1BG8jUVyROgTZ68amxR8yB
	 T+Utsl+qo3Upw==
Message-ID: <sashiko-outbox-283790@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] PCI: dwc: meson: Raise N_FTS and advertise the
 matching L0s exit latency
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261222-b4-pci-meson-n-fts-v3-0-5f84858b41d5@iav.lv>
References: <20261222-b4-pci-meson-n-fts-v3-0-5f84858b41d5@iav.lv>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 05:12:05 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("PCI: dwc: Let drivers set the advertised L0s exit la..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-pci-mes=
on-n-fts-v3-0-5f84858b41d5@iav.lv
