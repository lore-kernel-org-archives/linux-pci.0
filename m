Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093958;
	b=XxZLhUArJabjE+bS/hw0qaPA6VRyZoUbToTCvCiH8NQlGVAJGExKjep0jWQdTuj/91Fv
	 vDuzWY/vrChrnb2Zhts4nAegiKKyZSCu3BOp65bi/ZGx5TnX75pIDmpsR4akmydN9jlQW
	 o8VITB0Hlw5FmiJ3yUQAcFlZfh6WQV5HjS6bFrc3yfUw6H6/J81Kp06eU1WblRmeNCF+Z
	 eRQ8rrbvOiANMosw/FH1klgig6AO/1H3/PHQV2cZ3NIE418xk15EZH/RRVqmK9GL7IccY
	 dqFfhntBq9ykhg5+cvOMY9xdRgplHeuVf89H9LFW7HJBiPFqhFZJ5Qp3/wfbMXNbbkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093958;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hTnpkDdICuc1Pc9m1bghCBNo2lt9S5sb3R1KTVPHaH0=;
	b=AM7J0xjF6osng9fNjpReFoElEFUqBzvdlrhcCqHtKWoQv8E/pwDTkWT++xN74+9MTAg6
	 EV10jVbnJEREsxffhE78UEazrQX2VTANo4XRdB1C54BdVboXtHyW4+ebJuqRQ2icSklww
	 k0M2RtlAROIkuSplToU2y5b3VY9jjV5G787UVYnNZOHS3y+gSpOB+Avp7vtj1QNgc6/PN
	 HcOQCBynGGIN25iJ6iwUUUq4KNqjgxX4rQLx0Z+cRx25IGdx6Fqh0vWRox7okTKvBVscr
	 j2wYQ6n91of7bYzQr3ATeqvjkLZpc+tDRpSMvGjTbFRMifTAH2lF2VDIivWCQRasDDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCTQ+uSR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34DBF606A31A
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 06:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCTQ+uSR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2E2F1F000D9;
	Thu, 24 Dec 2026 06:32:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798093958;
	bh=hTnpkDdICuc1Pc9m1bghCBNo2lt9S5sb3R1KTVPHaH0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eCTQ+uSRlqoD4D4OMVN7txTBQE4ARWEpYQPaN6/VzZcyJQ1R3Sg8a1Fv1FzhoJ7BB
	 gpE27DteTmpllpUNJBER5mixVJvizWIu3FEunVV0bQPd2qc7Fz7Q95wNrukzEYzOep
	 RMCgP+ncrlqamfrajJvzavremD+bHCjEBcnIfnaH6LpCuJLc/UYIbfSmhcBIX8qGX7
	 CEenFtuuaSQ/zzjXfnOAOLexPLYZHHBW3ZtPgaVJUy+rDbHc7SN2oVAzY4FJCekEKW
	 4UgXRdFb+aXDnoAYYMe1LjNrPbQZdWbe6qqAiCUhEuEHlvTXmSdFbIlgaNRr0KFEt/
	 ZnWcDvLl436/w==
Message-ID: <sashiko-outbox-286939@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI/sysfs: Hold device reference across
 device_remove_file_self() in remove_store()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gaobin Huang" <huanggaobin23@semi.ac.cn>, linux-pci@vger.kernel.org
In-Reply-To: <20261224062223.1727139-1-huanggaobin23@semi.ac.cn>
References: <20261224062223.1727139-1-huanggaobin23@semi.ac.cn>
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
Date: Thu, 24 Dec 2026 06:32:37 +0000

> Commit bc6caf02ccce ("pci: use device_remove_file_self() instead of
> device_schedule_callback()") replaced device_schedule_callback() with
> device_remove_file_self() in remove_store().
>=20
> Unlike device_schedule_callback(), which took an explicit kobject
> reference before running asynchronously, device_remove_file_self()
> breaks the kernfs active protection on the remove attribute without
> holding a reference on @dev.
>=20
> When remove_store() on a child PCI device races with concurrent
> removal of an ancestor PCI bridge (e.g., concurrent writes to a parent
> bridge's and child endpoint's sysfs remove attributes, or hot-unplug):
>=20
>   1. The child remove_store() calls device_remove_file_self(),
>      allowing device_del() on the child to proceed without waiting,
> [ ... ]
> device.
>=20
> Fixes: bc6caf02ccce ("pci: use device_remove_file_self() instead of devic=
e_schedule_callback()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gaobin Huang <huanggaobin23@semi.ac.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224062223.1727=
139-1-huanggaobin23@semi.ac.cn?part=3D1
