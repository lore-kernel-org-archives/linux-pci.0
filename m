Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915612;
	b=SH+0Gp3m7CTDmd+UrcAfJS+gXUMx2IXXPXiFzBtDz5OzuQvwS8Lql/p7kOXx8ZJg1kST
	 C5Fj0mpW7GkoCfz6ZI0+Md6cJSXkVmQ/Hgc/OpvgU4D1FLrtAQL5yO2Ixw/Ujdq5w4/gm
	 G14Vs8uUxuIgq9dT2gH6drSnct6MI49zVV5newyg+A8jMoyvE3rjvy+D7U3AQuv1Trtax
	 JKuX84ur++jT3vOgoj/bPB25AKgkhCyYlRGnhC1hEHuvtxxAcfvH6gdVmmIStijEChph9
	 NaWz5w4qtqUtTAd492L821EGbDFYrYm2pzTMXA5HlAf4LNjpWD0BbrL87VuJbo2Vbjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915612;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=agcoptoY/D8vRj6QZ1lQZYufSt7n8/GwqMXnS6Ovgtc=;
	b=OPvC2ydYiKgghAan6PF5rfWWp7htwax3yEkhDW2sNEs8mS1sagL5AJx00x+bgX0xSuD8
	 nZXU54Kp4OKr8DtDmTwqWVV4bQ1mncLWDZdOEeSbJBs4NLanpReagTOw4Zk4vSkiv7eB6
	 aPPNu2SLXLZClFNG6V8S+cprWEE9cMhSJD1NbJ5aT32jnW2QfxXHBHT0Wt1tFYChMwqRk
	 BAaT5AMYO9Bi6RfaNEtLK95+JtMh8HBsR45/C8EJ7nlTIxnZH/w6pyupuqI+IViuj32iu
	 4otgXsz5ug9GSlPuBY11wkxbfg29EKa7aM/iaiQRwWcaZrItyTHN5idwU8i3UqGleVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S/+6Zjxu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B71606A330
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 15:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/+6Zjxu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF4ED1F00936;
	Thu, 10 Dec 2026 15:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915611;
	bh=agcoptoY/D8vRj6QZ1lQZYufSt7n8/GwqMXnS6Ovgtc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S/+6ZjxurbrHSvpXCiul76qU+a2WmSOgJ/0UQb+Gj6nahJwf3Gc41mIRgym7n879W
	 j+flB1bvCQ7MXx345xIZFErZt9sv0aTJU3yKdPELhLfL+vgVyLP3T9R5aZoG33jjmI
	 elTj94V1FeFbZWnHDBnZzKb7DbkNVnoFtOMDbhe4U+e5XqUk2LgzPdj8vE0nIko+6D
	 IyFoj+vnovUjy7QSb01BC3WAyaq3qCuiesWrMNWGx1AnL1CxWt8Y/gqGvjMZ/dFk+W
	 3HpZIdFt9Ql67uBVPnuBsyzQO4wY/yYIXWPXp2ydftiaS2nbHbEfTmVa+PyB7wB5go
	 cDuc/nYj+SSWQ==
Message-ID: <sashiko-outbox-261414@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] PCI: dwc: Skip the empty CFG1 window for a two-bus
 ECAM range
Reply-To: sashiko-reviews@lists.linux.dev
To: "Felipe Infante de Castro" <felipe.infante.de.castro@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261210145748.321976-1-felipe.infante.de.castro@gmail.com>
References: <20261210145748.321976-1-felipe.infante.de.castro@gmail.com>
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
Date: Thu, 10 Dec 2026 15:13:31 +0000

> With the iATU-based ECAM mechanism and a host bus resource of [bus 00-01]
> (bus-range =3D <0 1> in a device tree), dw_pcie_config_ecam_iatu() progra=
ms
> the CFG0 window for bus 1 and then requests a CFG1 window of zero bytes:
>=20
>   atu.size =3D (SZ_1M * bus_range_max) - SZ_2M;
>=20
> dw_pcie_prog_outbound_atu() rejects a zero-size window with -EINVAL, the
> error propagates through dw_pcie_host_init() and the host bridge is never
> registered.
>=20
> resource_size() counts both ends of the range, so [bus 00-01] holds two
> buses. Bus 0 uses the DBI registers and bus 1 uses the CFG0 window. A
> CFG1 window is needed only from bus 2 on, that is for three buses or
> more. The early return tests "bus_range_max < 2", which lets the two-bus
> case through.
>=20
> Return early for two buses as well.
>=20
> Tested by replaying dw_pcie_config_ecam_iatu() and
> dw_pcie_prog_outbound_atu() in user space against memory-backed
> registers, for every bus count from 2 to 256 at two ECAM bases. Without
> the change the two-bus case fails with -EINVAL; with it all 510 cases
> pass and the CFG1 window for three or more buses is unchanged. Not
> tested on hardware with a two-bus range.
>=20
> Fixes: f6fd357f7afb ("PCI: dwc: Prepare the driver for enabling ECAM mech=
anism using iATU 'CFG Shift Feature'")
> Signed-off-by: Felipe Infante de Castro <felipe.infante.de.castro@gmail.c=
om>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210145748.3219=
76-1-felipe.infante.de.castro@gmail.com?part=3D1
