Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323669;
	b=WRmFEHllSxUuNGMtWBsbITqBjSjF1tMaDyIG65S0yGim4AqjXqKYhadQaGo0Qn2pHyWu
	 3k6VqzYLzQLp6+q0fwiAnggGwxgfkXC7CX/oSQaMNweWlfCyEW4KRssDPOJnRjKVtA+AU
	 YNBKyem3vUnI4iIGk+mtFJ7bicLAd9fGydQ7gOYz+xfjYIGpu7FLJ9IbUD4AZjmIeMzKb
	 4MZhmplZxUNUbRmkdGbcL1LzlxxhuAFa5y9kucI5d3FERxN1Iow0ad0Q0impFFKfnGDez
	 rLubYac2FY7vTrGAIUG8CajNeTVkd+n7zJRFC5S/rkQKTihQoF41JdyEKSJm/h7cQpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323669;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=iGwiqpkwxq9psVLDH5rWyAfMuldoRMEHpMERXLNGKEE=;
	b=uGSl5x1MW4OGvH3m5H4kQLLTK2EUT0Fz0nhPYjToBDxScRjux+DiRwSx+hu7bJTh7rdT
	 LBKP7+T534Xrv6b9YlxdEk9ydhtNG6WbxhdbytM+wilIERmB9nkZiKgLnFeFddh7jNBLG
	 iCUMJTZp8S0T1nvIPwee/J33LLSDdd/Y1pEoMYdZjpQLfz+G0MJNF/oYO/bJsUU5sFgHY
	 QskKjuWuGSlS4GafEvFvmhqB12awdTw/i64a9de93L6AFQef+7T2A+yXq60bCTt7urItl
	 c3oItTW2vQRgkwVY6VwIhJtozqJ+2e360Ivukqqe+F5Er8hpShC6WBiul9IEXTDnokw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3QtF0Cl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A079606A322
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 18:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3QtF0Cl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91D461F00893;
	Thu,  3 Dec 2026 18:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796323668;
	bh=iGwiqpkwxq9psVLDH5rWyAfMuldoRMEHpMERXLNGKEE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X3QtF0ClOF1qeGmz3VFTosa9JOxCTQRF9Cm2mkZdvKjhA+8wQfszfC7jRLm25+VCP
	 OL6YKeNiNbDES97w/A2pRUjxySjJMz2Jvk8T7EaDREUIofsQzgZs6Nq9YrXJPltWl5
	 eQMA1EuO6LhjLCuIQ80YHEdkZMTyeGyE4UjUPGg0sLf8ZOIR4IHu6QskQhKr5dxfPZ
	 oBD6G9sscHGvGiZJYOPGendg3Dc4y5OZwT7E5aeqEjlHRXOaq2SWbc28hx+Q3rlGCN
	 U+shWNbXEfRblec3w2z9fbcvDs7PTPeJ3ng0GC4GYTGShMbLuQeTBENJbEJ/Z0FTGS
	 T/Ec9BrkYTUSA==
Message-ID: <sashiko-outbox-248419@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] PCI: endpoint: Set .owner = THIS_MODULE in struct
 pci_epc_ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261203171642.440891-1-irogers@google.com>
References: <20261203171642.440891-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 18:47:48 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("PCI: cadence: Set .owner =3D THIS_MODULE in cdns_pcie_..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203171642.4408=
91-1-irogers@google.com
