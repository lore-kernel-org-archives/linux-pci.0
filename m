Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956745;
	b=gICUBzRtxvGehs+vknf5yFf6vvfrSpHWhBo2Fhpz4S72ErkXNkou5VeI+UHgOaueMPGH
	 z3ZBvG06DKlWg90GoRkP4vW/ReqAzeql8V4BK1bKi1oRfvN3WOc1eCr8U6S4Qy8A2KD/d
	 ysYnhE2wBZV6lTAq/NXo5VugefROqTOLxhJOBLZoCDlLRrAE4nJFywZjyU1g3CTe4o+hC
	 f3zRCQEhQ8UKhcDVKpTzpxBpNK0rOiY0wMPRIjoEsMZf287/pxfC1wvglzNJena/zGs6q
	 DAmDjhl0T7Aqi9w0fEW27fyg+v+G7U64fVTxg8oVIchTXJ2tgD4514V9/TmMOm4aHTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956745;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cC6VQdt/DyU9BxBAtbUBYa1qHXx7ViaZgRygJCGjAI4=;
	b=IU4eCL3AD9Ns0Xzv/L1pFpGMdb/llrF8bVDklYWbpIhiewUGQV04aGQtvFTo9E80iiEB
	 of3V2YjqLrWPxza6Im74JUmiDKlKaSTR3B5aV2pbY/VORWr93PpJk7kwc3V7Hcjpqba4L
	 EjkA3+s/WL/iH8lAb99qACu9w8X7iREtCh6jxgEWMYiegRkEA5dPwntDJTTFBqVfuagY8
	 6LLrNu9SBlt9tFRm7erXLPNbXnPxiXA7RXhmnogT+RTJVKaQBDsWsoUcI7Sgnf9bJDmWI
	 rTmjbYsXF6qrIVtQtPj3ykd9HoH2r13Hw0hV+06wMeemUle+Kc4z7erLnuY0zxW24BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcIgyAI3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66021606A33A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 16:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcIgyAI3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E600A1F00AEB;
	Tue, 22 Dec 2026 16:25:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797956745;
	bh=cC6VQdt/DyU9BxBAtbUBYa1qHXx7ViaZgRygJCGjAI4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LcIgyAI3k+ayaiLZgs9P/uls+DFH/Y1E/GXuTgzjeGMj1VdyRvjaBBlGuUtL9tqgI
	 hiYarPoR+0FKPbef6gG1487MbTb5QtG1ArlEz8/LtNrCtDEMwNBWxRG3u8C7Rxlz+H
	 td+tCKXnw0UNQmrT6GUiFBTPbaa3CyIBDQ+8APCFUOuUhAxC5HxpdJKfA6m5CczNzp
	 gioWdMHZOCQ6kRETSytD4SJWby4072Q3oE49gi2drHxdXh8QICZIINEJCL6Ymiu1zi
	 rln5oRfnyxsoW3rxZ6OMe5QjFtDY8ZygexnRUg74ghTKpluCLzHC3gVh9xOL4ZyyIk
	 pJMCWSTRYupmw==
Message-ID: <sashiko-outbox-284596@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] rust: pci: reject non-MMIO BAR mappings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Georgios Androutsopoulos" <georgeandrout13@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261222161752.2552094-1-georgeandrout13@gmail.com>
References: <20261222161752.2552094-1-georgeandrout13@gmail.com>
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
Date: Tue, 22 Dec 2026 16:25:44 +0000

> pci_iomap() can return a port I/O cookie rather than a memory-mapped
> I/O address. Bar::new() unconditionally wraps the returned value in
> MmioRaw, violating its invariant for port I/O BARs.
>=20
> This issue was previously identified in the proposed port I/O support
> series and remains unresolved. On x86, accessing such a BAR through
> safe Rust can cause a kernel page fault in rust_helper_readl().
>=20
> Reject non-MMIO BARs before requesting and mapping them.
>=20
> Verified using QEMU's pci-testdev on 7.4 (c912c0c963de). With this
> change, MMIO accesses continue to succeed while mapping a port I/O
> BAR returns EINVAL.
>=20
> Fixes: bf9651f84b4e ("rust: pci: implement I/O mappable `pci::Bar`")
> Reported-by: Andrew Ballance <andrewjballance@gmail.com>
> Link: https://lore.kernel.org/rust-for-linux/20250509031524.2604087-1-and=
rewjballance@gmail.com/
> Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222161752.2552=
094-1-georgeandrout13@gmail.com?part=3D1
