Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928556;
	b=0B7nVlXd/1/eNm/mHq/hugV/dzQ2UUtobn7OKT7oRrd0jReZgwZiriYrL8q7kIYF3xr9
	 H3u3jJgs13Xh9hOKTS1QFWhtmROzV6PLQh7W7E+4Mgkdktnim8YlcLqVx1PHzHZ2EmMUz
	 IEacZs7+Jl+w7wCWGnuPkAGhzOFMFWSOjgJgpKPB+s6DMy+yksjhnFto0pkAMbmvKYVtZ
	 U1IxZEqA/oQk2qRoKaPJoPbdUW1HWmqg4I7uAM5mcKWWuMc5gvHjGlIJB4SO3km7HJsGX
	 Q0qeM88RxwzahKrUTqTYhqqzD0jHJiZ/kjHKbhhGAtP6Ot8IMZ45X1dzn4Aw+4hECPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928556;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rp03CcvAQ7ykkKQr0LdmuHTopD+mrv1ozIbQS6Fh4Bo=;
	b=Bxr5bjgOoOkxRuimP3ey4HHcK84T0Lz0bzYaXeXNi8+zirAv41Y72zvXv1P5AaxeZKuH
	 5Woae7g2RIm3BED9nXOKu/ZuKkDQpTWbrzSbWP5tSGkbpCh4dZ69nDKZNuSQlLaB6lKW9
	 nWy619Z/5vX7qSAFIxtrwcVoPvEKyA9eXP/e2FiokGDKZq1AMb8rGnEzK1YX6hAakQ4t4
	 OgLVRbuOY6ko0VfxiHC+pUi9ei/nJoI9OwvWNZh1mgFjlRxW5pqULHwP78Uedybn/99Dq
	 jH/W+jmm4CaqxVt7koNCYZzSf3k6Svbxi/nS7zCTll95aSKolmkiZIVl1ffDfMWGrwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTll2oPA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495AC606A333
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 08:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTll2oPA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3D0F1F000D9;
	Tue, 22 Dec 2026 08:35:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928555;
	bh=Rp03CcvAQ7ykkKQr0LdmuHTopD+mrv1ozIbQS6Fh4Bo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UTll2oPApMEaNc6cFCtWdj52lINJy3c2zcsIOSTRaSYj63ceZL7heWsqQPSr0js32
	 EEJdyVslgTjhOf4PWg6ZEbAw6/rXgrfM58H0Ur56KC6vdrXqlIVcWsLZb4YLMMjfIf
	 +c3QzWnTqBu+KPo5jpLZY1vRy/RYW+EAWqXhCs9oCBDcN1gc9NTen8DwsjM2SWWKtv
	 68Zwl8RUoAvGc7XwWXx7bB3F86wSEozkL4Q3HDT32Xuaje2V/B93kDTGyrh2lJjzIN
	 ThEKYX/mtRHozbi9h1X3Mg5Agd+BQWJiNJ+JsKqhlMeu2+w1xQSftwbAthvzdRHTNr
	 lYEbHmp33Pp6g==
Message-ID: <sashiko-outbox-284003@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] PCI: Honor hardware MRRS limits during
 performance tuning
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kai-Heng Feng" <kaihengf@nvidia.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261222081254.35582-1-kaihengf@nvidia.com>
References: <20261222081254.35582-1-kaihengf@nvidia.com>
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
Date: Tue, 22 Dec 2026 08:35:55 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 2 and 4: no issues found.
- Patch 1 ("PCI: Honor hardware MRRS limits during performance t..."): 1
  potential issue (1 Medium)
- Patch 3 ("PCI: Allow larger read requests on eligible pcie_bus..."): 6
  potential issues (6 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222081254.3558=
2-1-kaihengf@nvidia.com
