Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153328;
	b=3fZlK79WAxXZIol25WPgnGbRHbrV+1T6bJtplnXqAr+U6fUcXcvv6+pTwelA1bBKjDvB
	 pypcJz7bCN6tfvzppFBkF+8Dg28fGXR60MoIEiWbR+/TqyqUds3Yd6QVjx4zHUU5tQKst
	 duZ7pJmlmx66mlfM0vNI8z2GSaLdW0OJbgmzSRX/WNxKMnsD3DHBQYVioeWA9QCY/gfcg
	 +1iE2G67MIuOtlHnRVExJB1vWSIHqercDmYIYYAc6gvmOgICNircw4g+tklVwN2/V0dT0
	 ZP6VVBZsBYmIZYCtaTPba1YSTgaEgHaAa1iHSl0yareJiZ4pRPv2MbuT7G7HSlMkhOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153328;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+Ko3vjReI/gW3PFJfKskHJ1YC8K9E5BxwNRRwL6yErk=;
	b=jesPIC14H01IGjoOHe3vVwNSScW5ymn69orR479Usuwbky2wEHtBfXBLS6H2WcsXG9aP
	 d6KZuQmYGZ8A/qgEAzylHoF6hZ+reyxqPA//u2bkuGMOKVFsR7c8tlSVOTtzKV9LQ52Cj
	 4e2mahllJ9/TDZxhU8+MdafDal+W6wht85f/Yuj23nNB7OUws4vdhNJNBPXIiW9iLWwpS
	 dIfeBaggomBwN+17TEvqEg1kIuBFh1Ay4GETJ57YqGa9h96EzBJUe9z5HWY4DbvTUMviq
	 JmdSo/1Xnft9x8RHGwQ7nFK/bYkA+V/ysnGPbRxkqzu/cIvp+fUlFfZOjv8VdmLKuqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mY5Ozsu7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55160606A31A
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 19:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mY5Ozsu7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF6A11F000C1;
	Tue,  1 Dec 2026 19:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153328;
	bh=+Ko3vjReI/gW3PFJfKskHJ1YC8K9E5BxwNRRwL6yErk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mY5Ozsu7XZSXah3Yk6+Cgzqm+9iRDNl0mlUu6gpPxjbafBO9uiDcPEGGsn2Hu1tgN
	 tB+gurI0S3ens1GFDtKtS31HdhMfPnh2G8+F2/mhpCc9hTU2lTBxEuZERVuLVbjHZC
	 VBomtj7olCj1ynl6HuONqva9fgkoN1qOmWP44rqb/oZLpkzm8to1fZzlYhsqXdYtGH
	 Wp6b8bCRGj/cXuQelCNv3pcJhUu5EJuOwU1pdDPCe/kqq+/2iGQCRaf2RaQSuGCuSo
	 N4H5dsviTcok9x4wWpLmTA4dGJzJ5124OH7otkh9YcoS9G6AIWt/wQO6Q45h7OrMgN
	 0aKv4Ys77z1YQ==
Message-ID: <sashiko-outbox-244059@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: fu740: Check return value of
 clk_prepare_enable()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jayaraj Devaraj" <jayarajdmit@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261201192218.35189-1-jayarajdmit@gmail.com>
References: <20261201192218.35189-1-jayarajdmit@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 19:28:47 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> fu740_pcie_host_init() ignores the return value of the second
> clk_prepare_enable() call on pcie_aux, so a failure to enable the
> clock is silently ignored and the controller is programmed anyway.
>=20
> Check the return value and propagate the error.
>=20
> Fixes: e7e21b3a339b ("PCI: fu740: Add SiFive FU740 PCIe host controller d=
river")
> Signed-off-by: Jayaraj Devaraj <jayarajdmit@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201192218.3518=
9-1-jayarajdmit@gmail.com?part=3D1
