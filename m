Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157583;
	b=Qp9z/P27Ia3p5ukgY9njzOzOI0SwPZjGlufvMIRBQ/gIUzLrqorPynnMJ1tCWlAgPsg8
	 gW/zR9qcExFW6vEyPyofvRRu2F1k/bSLR/UTydXGsU+T2mq7vTtL8pOy5nhvGP/5N/Aco
	 mCsw9f4FXbda47hLPl6cqfzbJl1XpLB66gsa8k8GQN37Z/o15iQwADs67P5y1JFRHFoUS
	 U/bLa98EWK5KbrwF4n9+yE6vMmPw/zT8+nuSPUvc8CzWFMo9R4Gqn1lI7rA0rSoc43puX
	 1PM5AxoopGSGpX/AmUQyZTPDk6kJELwaGBQj83cl5Yx4d00emYPbHK0nD7nnqYl2aRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z5+GGXtTG8aOlP25LzyFIMnMIbhc2YTErmLP0zwL6N0=;
	b=vyH65mopPgTaToMxK8eBcScaibdynnuOUz3LgKsxCWxiGZsXvZytHaFpXOhlELpndQ/Q
	 vkXHKR+SZm5nrYaMBjHr2DjSdhryzG35OZrQe00XwiFJ+zO0UWCVfJzA2nZSQetuER9Gr
	 AkL3pxGVebmHH5f0DVGWhq/15s08gYUuNbqgPJqfqkNjumPY/XgcAsm49KwoPXsMtGeWn
	 NNE/KOoYtAHobJ1uaehh8TSstOR2h9e8noKEP9kBO3RihqyV1RdMbKETaWnbP9wlYgICM
	 P7nSbFRoP8K/3f07OMsKQtLbL1DbtLOaeMB1M9ffovz3oQQXIbU/WfRfobrQpim4zoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mby0vKUb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4310E606A31A
	for <linux-pci@vger.kernel.org>; Fri, 25 Dec 2026 00:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mby0vKUb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01E051F000D9;
	Fri, 25 Dec 2026 00:13:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157583;
	bh=Z5+GGXtTG8aOlP25LzyFIMnMIbhc2YTErmLP0zwL6N0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mby0vKUbnYqmAjh4dvlFBgAtcLO2vJbjnV3v8rU+KbXFSTrWfYVEysu+q7AsMMv37
	 IIaLDtmvQSl2mx6s5lqWA8QZ+nH8acAagGYOHP+AaxKmnuI1WShhCEdbuWYvaJPdqb
	 VVTGo3TjLwVkbyKf1WAtxM0cgwkkb+BeuYM8Xr/SsnyxKIQ2O+lTdMfkBmoFO9EpqO
	 k3TwBhXGmSbQ1SV79KLpN0H6J3q/lZuTfJHaGa34MXwzsRT9DyNCH2lUxA1WGApf0W
	 WDFa/KeSBkHh1we/3vCLQo3X7ifCi0LZ0mLDqXH1a+T7DfmzEqvv/zOlICNCc5bDa2
	 ijOOlsc86iwQg==
Message-ID: <sashiko-outbox-287769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: endpoint: validate vNTB memory-window indices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261224234534.2358122-1-shawnq1@163.com>
References: <20261224234534.2358122-1-shawnq1@163.com>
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
Date: Fri, 25 Dec 2026 00:13:02 +0000

> The vNTB command handler uses the host-provided argument for
> CONFIGURE_MW and TEARDOWN_MW as an index into vpci_mw_phy[] without check=
ing
> it against num_mws. An invalid command can therefore access outside the
> memory-window array.
>=20
> Reject out-of-range indices in both command cases and return the existing
> command error status.
>=20
> Fixes: e35f56bb0330 ("PCI: endpoint: Support NTB transfer between RC and =
EP")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224234534.2358=
122-1-shawnq1@163.com?part=3D1
