Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602317;
	b=dnXgb0RnZNUxcg5JnrrgzKso8Dk97VfEbjc+mIUIdYYVNdrGIAy3xsTLyN5EvpItUeRN
	 Y0kvsUDAunPypHrNIZ9Z0JCHUHtiGoSdkzIgD8Z6hQa7HQy9aEWJP62/N4gURS+LLR7mx
	 kMdEiQ+DieaI2j2fMH40p6JbYlJTsOZ/Ya+WxpK4ic1Etvm+sQjJypcRVLfAjWvV6ggnf
	 geCE4ngdcHgWffXOq8GCbFLVeS7Nq23lc9UTomJWOxqDOwppGu/K9mJg0059IoaaN7PyH
	 yKmDOaO3givlJICmWxO6iVZB0iWX5FnvFFhBzG+pye1l9EbvA3Kx1G29wttQEqciGNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602317;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oKwZ/pQShVb5me6AXnW7DDOtNz8h6awzBXRoiaKA8Us=;
	b=P5CoWaFav/baSNJ6jRYVD4Cxw0g2XwmTNnHqqkK3/93sDNYnh3AnJQZdkPwi8uL33Bgj
	 DceZX2zY7T0Zz/B2TIqJrMRjLGvTA7afxvSQMDMYQZpzwWebOannNRjbZrl4EhvLTc2Av
	 JUdqjmTMQlmeot4EfZ+Vt/s8V9eSUoaTOm3Lce5RDol3rxPyI22LQdvtyzl0RSt+A694m
	 5uppZk0uX09/SpRwo35dR8T4nbk80QsjPPXvyNsJxoPXL5HopPF2mUXVM/oMGtZJbKrOM
	 TmObDz+rXPd+g74ODGZS2VKoin/pzLNHUl9ajpobvjpjkhDZgZlWLhC4nPWsfgIW8hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DWAXN4vj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D781606A32F
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 13:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DWAXN4vj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 588F91F000DE;
	Fri, 18 Dec 2026 13:58:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797602317;
	bh=oKwZ/pQShVb5me6AXnW7DDOtNz8h6awzBXRoiaKA8Us=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DWAXN4vjHsDWmVeqRMxmZxCJ18WbXFYBaZnyNUklW/1vgCV8xWBoStv+/g7iv23O2
	 UbQqcfwBL1/qcb6CBCmY6hBYh+t640WciIXmS1ZhOfFadjXUtGuwVCA6mfvKwevKk9
	 j2uJq4jEU1k2TvcDHcXJVr3lAv2h8voKbm6cH3tNb+KODwwjjRAqjqWrCAwMUUtxZm
	 5vvzoRvFYbxMyvrV5y6jJLRxYoZdbSt7PEZViHGdmh4qyErplblRVBkOSoGRGv1QLY
	 mE8rjiVT275rwUutS7YS4W4eIfZBVqDhLLhkm9MYVZk4mbae7csrMf/wY22f9FHlww
	 mWQZ7JMBRoqlQ==
Message-ID: <sashiko-outbox-277828@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] PCI: pciehp: Handle a populated slot whose power
 control reads off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fernand Sieber" <sieberf@amazon.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261218134501.3198-1-sieberf@amazon.com>
References: <20261218134501.3198-1-sieberf@amazon.com>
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
Date: Fri, 18 Dec 2026 13:58:37 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("PCI: pciehp: Remove devices below a slot whose power..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218134501.3198=
-1-sieberf@amazon.com
