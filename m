Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944228;
	b=OXg1HNOglF99I3e+eima1r8M5ReuL5pW8+YKnVRs4PmITs+e4rR5XIwULMtnxhtSjKtE
	 5XZ0om2aqUn3kcy+cBwr89BOsZ+ZR55A5TlPEs7lnW6FozkcafQoNGQWp3TKgd2jEg/hZ
	 RZNqPepAEMmduZmc7IADc1KfAeQFUVMhQKgP3W4Cr9pNc5KJbEZaMGUcNMsJocvsgBQqd
	 9w5H10DMSk6yAhTxWYlm/AXZrkqKJqP2tjQcfQ8Fwmxe2Rv9B9In93sQHSdCbBaol1jyu
	 xJ4QqOo9QBoYPGSSr7P5RvyOSky7AncI12rQJdZX+yG8VyZpWllMGDnD5yweUz7xwMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944228;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xyRRvAGVxkPcNMa5XXTWVyHRfJJY3juBgqROposAUC8=;
	b=skyOjWo2+3N9Mi2vf5Cx4p/BF1oQEgFT7ZZP0Uk2GCHz3ViLha3Yf9G6UCiRLu/UexQM
	 bgtZlaGqXUb9MFI7SaSyg91GP+c2pQ4+54/xKr+f0NwXADXxGk3E5Vy/XY6Rh83OGRjVj
	 hlP1iAZPhsvpb/fH6IRp+mZOKOwWk2sCHExQTc1L+38axwGY2UR52qdw8itdkMsBP1CvW
	 5Jy63QSJrEzVrbHXvXu8PCCfog5ZmDKGKoVacyvHIz9zB74+l+uZH/0R46bXoYSma8ajh
	 ImpQ/5jS1WFNe+/ik0+B0Ux298qoetbDXYPD1HzHjXgSsa9KuxoHEB/eUI2+cS0kz8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKOogebn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C0C606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 12:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKOogebn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 082DD1F000DE;
	Tue, 22 Dec 2026 12:57:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944228;
	bh=xyRRvAGVxkPcNMa5XXTWVyHRfJJY3juBgqROposAUC8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=GKOogebnFw0Qn3mQRJw5RJIgre9AP29FDLWuwPMuGO30tOY2od0fHiKoRtxXpaiCo
	 zE4TxtgcfINH9AE4BYZFH286SOZpqHeXB2m5AnwNqi3s+u/Ve71zStWVVjXvjnDbgZ
	 Fff7YsH3cKTbUYUuc8cQ9dboA554zrPnr+vMoC08qjFFI1/fKzk4/dsc4a7RBauJ9D
	 GNjEQy+8pu8Y37XjhsBRFSnA2OhvKnk+JnFfWhCXJCyr01y0Q3hg3sEhnPtYnFysBk
	 Y7C+6Aai5CaJVpO65EXP2dqP5P903MIRZN+HyJc6nwIlOSxVK9Dqku5ZYBQ6YZ0Epu
	 9y0bG2qQWvRnA==
Message-ID: <sashiko-outbox-284327@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] PCI: Lock reset devices from a topology snapshot
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhang Hongtao" <zhanghongtao35@huawei.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261222130110.2516381-1-zhanghongtao35@huawei.com>
References: <20261207125723.155345-1-zhanghongtao35@huawei.com>
 <20261222130110.2516381-1-zhanghongtao35@huawei.com>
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
Date: Tue, 22 Dec 2026 12:57:07 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222130110.2516=
381-1-zhanghongtao35@huawei.com
