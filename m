Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843596;
	b=wj3PAQMjlnCxOhwYWMveknc/i8dzkNJZb4Y9vQJvPEwfZVga+rW/gB4WAWfH8/P3j9D1
	 B4JM6lmDu6l2Lxe1GrUFKOCbgkHOW5mG+qOkdL7LiEXbg8exIHub4LA8ScRWsVQBaV5dE
	 FpGiC4q/4WhE7KyyptoL45gcF/6L4bhRsQHgz/7C7pX7+AA0ODWKjjrckUI4oCuFQz30+
	 Y1WKhTjWvzONoDb5UqO0xT1SuEp7cwnoF+QBUTM4P2AOx/PHH90qh0mO/HQewW7aY9L7y
	 QbPpHgxCeiGFkInsAIB9uknzGjTXrcIkXwQAcyLm8iArFdTPg0SwRWQjp3o3mnM4xEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843596;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mL/5mgipmoSpu+fJ2b+Xcm2RzaJUm6UrXOqMDm1dHdI=;
	b=WFJBIrz1eHYYe8J4nC9koOvTenyprQk9/EzFfeawcEU+KRNdTVMBbZoEJjvPa9IpVUfB
	 rIoy6g1rXmJloj96U/3eFRaXQt7NnpZp262af9OfY1Obh5yKZc+/K6hPYH6/1WmLeky0j
	 NrhNthK3L/MpDDgkKz3AiT8CiJ0h3XBiNCBcVbO2Ie6krUdsJLjU6kKoDHzPs9kMJkfGx
	 LjK2G+g8IS6aRbw89s2q7FanH9yqigUYyFDfTf9w90dP0giugC9biDmBlWdA8n9xk9s47
	 zJtLE/SlMRrtnYlljYhKh2xaaUH2WDovG6/LKK5IUrd0Ed+eq0t6iP+3FmipsmOTfVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=caIduMhx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008F2606A31F
	for <linux-pci@vger.kernel.org>; Fri,  1 Jan 2027 22:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=caIduMhx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD7851F000C4;
	Fri,  1 Jan 2027 22:46:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798843595;
	bh=mL/5mgipmoSpu+fJ2b+Xcm2RzaJUm6UrXOqMDm1dHdI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=caIduMhxH1J1ba10iggire6iW+pdydg5knyw0SB7uUgfvhSLRuadGfGCcOhItHDyJ
	 HJX3vkKkniNb5SdW25tNKkMp6IQfevCYBlFVLtx62bJ+YRyZhpeCwFNORtQ+s4rJEs
	 UDb5vuyHs8Yclo0EWj6TozBLHJJRCtH2nrMS0xT1ENTaMLzsKO2n0HLlT7ONq5nTOW
	 7JQpQPAQKWia8QwQ03qh0Ne0oSfrN/prOoOybr/Xn6Tc6Ffyppl6GETT0mj/sOhiCo
	 a9C1wad++MVbAzUIvR8Yd8XNaAAjDZY+gCpgO4qQWGWXBEGe/1s0J9itAyLjb2rHMf
	 27XihuML+CkyQ==
Message-ID: <sashiko-outbox-295069@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/portdrv: Unlink RCiEPs from their RCEC on removal
 and shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20270101223702.2292953-2-rathodpriyank@google.com>
References: <20270101223702.2292953-2-rathodpriyank@google.com>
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
Date: Fri, 01 Jan 2027 22:46:35 +0000

> pcie_link_rcec() sets dev->rcec of each RCiEP associated with an RCEC,
> but nothing clears it if the RCEC's portdrv probe fails or the RCEC is
> removed or shut down, leaving RCiEPs with a dangling pointer to a device
> that may be freed.  Existing readers in aer_root_reset() and aer_inject()
> also dereference dev->rcec across sleeping calls without taking a
> reference on the RCEC.
>=20
> Protect struct pci_dev.rcec updates and reference acquisition with a
> spinlock in rcec.c, and add pcie_unlink_rcec() to clear dev->rcec on
> portdrv probe failure, removal, and shutdown (after removing port
> services so active AER handlers drain first).  Clear dev->rcec under
> pci_bus_sem via pcie_clear_rcec() when an RCiEP is destroyed, and convert
> aer_root_reset() and aer_inject() to look up and pin the RCEC via
> pcie_get_rcec() and release the reference when done.
>=20
> Fixes: 507b460f8144 ("PCI/ERR: Add pcie_link_rcec() to associate RCiEPs")
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101223702.2292=
953-2-rathodpriyank@google.com?part=3D1
