Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222898;
	b=CpuFIOO81n1+P2yrKJ3XjrBlJk6z336lnp5Sx9sP7hnEgA8hkMsczKgN1L9IUCRPJcWc
	 KAdYlR1289TqHwibveguvwrtKOva48c6MTQHQDcZqA6QHjVqFWprYcefc9jwuFUF67+OO
	 HwRPDgU3wFX4BB6vhLV0uE2NXL9D5Zx0FjRBUk3bkXY0aWu7r0/U6TfLYHsEPI94JMdGz
	 FOJQ1kGQX3J24TnL4JyYdukRdwn7YDe7Rl8WiTmD/vp60Xc7l6hw8KZ9y/uAAjmfpGU92
	 oAZGPaaOZfB+AOM2ZS3NzKP1cHD2vtcFpoICzL2PK5hXGCE3d75E5rQBhU6+K3Kwnag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222898;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wH4cVOS1LPAIY5nvJjgX/Mcjh9NBEsjORnuqydWqcoc=;
	b=G6E1fEDDtRzEL8M++U3hJDN/sfHs3L6KfWzAKYnvUdX8fcwvHcQvc33gk1Wxv0ndY4Gt
	 Sk2oATs0Q0kh1+uGRywNSp2nOBrkxfT69vPs6jRcvhANks9pjqmsJc3idaFVybAiZmtWu
	 znXCpEMwJpSqs5mpGLUYF5zE6AR0HrBVafJxUi3HuiD6yHhUghu4qEZLdMYdCc8IRbgGg
	 VFSQYIzqEVTM6Cjp4rZrr/f6sIiWTKPk6FXCeh0HAije5tjgPWeBI+7T0qjNvhVzG0ut2
	 hb8H58wEovXmcm1C5Nh17z6H786QqDQSWF8kiDIi+szYnRgxmNvAdfj/HxMBLRpOARw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9NFAWTV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18BA8606A322
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 14:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9NFAWTV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FADD1F00923;
	Wed,  2 Dec 2026 14:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796222897;
	bh=wH4cVOS1LPAIY5nvJjgX/Mcjh9NBEsjORnuqydWqcoc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h9NFAWTVGlimYd+H/idQ4NMQJFsmKBn9AuCXjsleb93gZClD3Cp0xlPfQBavv3WYE
	 zvcNe9UmxlrXCbwN5Iw51kdHfJ6ZW9BKsHIQ+8P02DiOuCG8U80h/K7SG0UEI1mD8m
	 HKmWT5u2wXn15xF5K/eofxNCpaHbGb4vRqTPNSbn984QWrqrfDTvrF37PiSpBihfxF
	 u37dn3EM+H+wSDuYvl/SkhCtkaNkpW03iiRat222ALS0K7cAgW5opXdLurjq1kV7Ve
	 X53IXsACQh8GmEHP7hIxiDRPzxHn0BCMv2gDIAsQ03tEOCASEyeVshrqqQffCLKyT9
	 wWCA+GmuJMf8g==
Message-ID: <sashiko-outbox-245993@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] PCI: hv: Hardwire PCI_INTERRUPT_LINE and
 PCI_INTERRUPT_PIN to 0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hamza Mahfooz" <hamza@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261202144345.275647-1-hamza@kernel.org>
References: <20261202144345.275647-1-hamza@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 14:48:16 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> Hyper-V Discrete Device Assignment (DDA) does not support legacy (INTx)
> interrupts.
>=20
> The current code recognizes PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN
> reads and forces a zero value, but only for 8 bit reads. If a 16 or 32
> bit read overlaps these fields, they may be returned as a non-zero
> value. Fix this by recognizing such overlap, and forcing the
> PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN bytes to zero while retaining
> the adjacent bytes returned by the host/HW.
>=20
> Cc: stable@vger.kernel.org
> Fixes: 4daace0d8ce8 ("PCI: hv: Add paravirtual PCI front-end for Microsof=
t Hyper-V VMs")
> Co-developed-by: Asher Kariv <askariv@microsoft.com>
> Signed-off-by: Asher Kariv <askariv@microsoft.com>
> Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
> Signed-off-by: Wei Liu <wei.liu@kernel.org>
> Signed-off-by: Hamza Mahfooz <hamza@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202144345.2756=
47-1-hamza@kernel.org?part=3D1
