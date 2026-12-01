Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152583;
	b=PV33SJSEaMdeS2ZBrnutNAT7UXBcZwPJjq7TLVQp56NXgOMjHPz532RO0zoA7OpmivpS
	 eQg+Vd5ZtyAYzQDRlew8oTJi4kswPp8T8qSjHLdAUoL0YLrqHSeKlg0hhBLu1oY/1imPt
	 QOBM7DJ3U0MESJ08kt+Ijmxs7KV1IqSkMI+iG2rj+Zv/8zoEb8gr/sUAxaI4Dh28jDKkq
	 hRJ6Ua+Qex4UMV76hvYduXKdRNhtsHlKEd3p4IHRXSOPkruzQgP9j9J1L2+/eaO6OXcWo
	 i8KE17ZZvpfADN7VW9Sq61TYIQrb8eb03271N1p3F8s1Nn90mV8C/13TTIj5TApGPpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=om8f7c4/tfrawbN1/JJWV/trM7vw1M2/owSbhtIp4zg=;
	b=oeym3Wjev/M/P+Mj9tooZ1babLRl72I9oGFnblRJzgTLz4a+Ck0NtjFDlKku2ocFhCiA
	 0vMznBM8/mAElgwCbiX8fflCZpIxNqIKdDzQN+R2pV8XLWBpdxmUATZzYsEg6q1bGZQsx
	 rwbYEIQdYKls/RBgEEsJ/IWF6KITZng81uNw3C7ttS4HURl+0i6gs/WGE2I7116YebB90
	 /9zibfqdzH6k+IMrzSTaFXtq5Y8qIFbRaytxc9hWu8V/jUTzKWpd3Ff+uj1PEjQbafSoJ
	 6pMKfC2qOBO9Yky7iBKph5BZ1gDw+PqHzwFWhgSrhAw7LHRzborjgRMmWKMBlLTUTkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3I1DGTy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB58606A31A
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 19:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3I1DGTy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A9CB1F00897;
	Tue,  1 Dec 2026 19:16:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152583;
	bh=om8f7c4/tfrawbN1/JJWV/trM7vw1M2/owSbhtIp4zg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D3I1DGTy6Bv2apByIdlo4keOjF1thR3ymYfb6VVWWz3831aWTyrFjZ0J/nSYFUnyO
	 cxBfdelPCorhKHj4CizI6angxVBOGy6OxMSE2RiGZnUcXStxx711iDv1dAZQm0mkkJ
	 WAmRB4gwYoET0r0gI3vP2qoXz0tLC28eNOrfc+rAQGhRbnw6RhSq1cikln8NFOOfYA
	 JI/VxEeJOARAOfh8bRA3f6doS9MN/4nm/F58kMFqhFR18muiteZd/2bGVk7WS8Vrr+
	 NPMgYqpCOxAB9zYJrsvr5XZwh7YKhTGjIQm1qmq2IFeTFrLmy3jXDn6EmRScgSsJIL
	 /SU3oZd1EoTew==
Message-ID: <sashiko-outbox-244023@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: fu740: Disable pcie_aux clock if reset deassert
 fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jayaraj Devaraj" <jayarajdmit@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261201191158.34811-1-jayarajdmit@gmail.com>
References: <20261201191158.34811-1-jayarajdmit@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 19:16:22 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> fu740_pcie_host_init() enables the pcie_aux clock and then returns
> without disabling it if reset_control_deassert() fails, leaving the
> clock enabled on the error path.
>=20
> Disable the clock before returning the error.
>=20
> Fixes: e7e21b3a339b ("PCI: fu740: Add SiFive FU740 PCIe host controller d=
river")
> Signed-off-by: Jayaraj Devaraj <jayarajdmit@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201191158.3481=
1-1-jayarajdmit@gmail.com?part=3D1
