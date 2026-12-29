Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584278;
	b=1ihECtsnaoN7QDTFtpD9d6V88rI3W5o4idPpA/PCn5Kf5lJ3YGTYhOusVNT7Q266tdSf
	 RBE4w9ECsKARkzMr14ZoO9Mg+dw9OgCAt2rl7m9wSufovzol2H7aeJMUPXYNX/oxJK1LF
	 B2EXPj02RnzrIwTp/RB0dI+58Vl9+Z1stLHq9ve6JwPlhUYg/LB3QRWCGp3HERhDB8Ru5
	 VsmaZ1tSCcvPDq7iTT7qVTlJT+rDFa7EVUwTIjNlfDy3Vdwq3GeF143IPMuxEGZLk8Liv
	 +5nbK5IH95YNZjqlhrIMZU/i6MP2hvL840H6db+RRMFWRy/JEnW5Q3bvbGGV64ZOpew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584278;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/Kb0lGLYy752eDqH+EUBkZoJ9nxC5CS7ToOMNaN0zwc=;
	b=VvWImfXoSU9YlymazAmRdO07g4zSGKCuD1gLeUpVT838rDWV25c2j8JIMGLfMGA8eIRl
	 gTylCtWN8WIM+w5LheJ2a4sD4Do9/KsanTe7MKXKpIQ0aS6WfNzIV6OLOwZQmjIO+BXsC
	 dTZVtqg/78jnH8A0yTomviGkIoLjZja6WOpesB472OqhIpy4QnoJ+fej4l3bpoOH5A14u
	 UklyTBuIcenuNBb1sSyUdwSCuq4K6c+VeReBeeJ75cQyhjTU4mXScFCYmBaWy9YUOOVwm
	 E0/fjj2CT4XCk11ABbYIMZLbPnt+rb+x7K9F9fkAAXvvY/6at1ZLpQ/REazgpKpgcDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XriMFS+j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA21606A682
	for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 22:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XriMFS+j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 852641F000D9;
	Tue, 29 Dec 2026 22:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798584277;
	bh=/Kb0lGLYy752eDqH+EUBkZoJ9nxC5CS7ToOMNaN0zwc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XriMFS+jScZ8aA7GFmwQ6gD5p+7XH7dtbuMRcWMGNJMsnT/K6s7yREuMyjC3dhPHh
	 PiPYDzVah+UYtUQ32p1GtN9ahW5u0GxpZF8JUda8wmmBFsZGjxG6CToYGXzFN0jAJa
	 Fwr3+k3/00RFikt+Nu+aP64mHhMynDTJwk+kZ/hiJByxUg0aEEijj3tuMU9o63ejBX
	 YNsASu/akFZ07pMZnawcMV1ldAOJIQCt7GLvmfOEpLU5fEDBw4ZfFpwDIw24Z0NHf3
	 p+NrwJ6t5UIssEnRJnYFANuqc+SajUbhSfQpOvijwbfpQbVwJ64qIW8qB+7RX/D1SB
	 zpBNHAq9zzD0w==
Message-ID: <sashiko-outbox-292143@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: dwc: wait for the MSI status clear before handling
 the interrupt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Sowarka" <alexander.sowarka@linaro.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261229-dwc-msi-ack-v1-1-f6d9f4a07134@linaro.org>
References: <20261229-dwc-msi-ack-v1-1-f6d9f4a07134@linaro.org>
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
Date: Tue, 29 Dec 2026 22:44:37 +0000

> From: Alexander Sowarka <alexander.sowarka@linaro.org>
>=20
> dw_pci_bottom_ack() clears the MSI status bit, but nothing waits for the
> write to complete. The device's handler can run before the write reaches
> the controller. If the device raises the same MSI again after its handler
> has looked for work, the late write clears that MSI as well and it is
> lost.
>=20
> With an NVMe SSD on a Qualcomm SM8550 and the MSI interrupt handled by a
> fast core (Cortex-X3), this shows up as
>=20
>   nvme nvme0: I/O tag 109 (b06d) QID 3 timeout, completion polled
>=20
> and the request hangs for 30 s. Only the last request before a queue
> goes idle is affected, otherwise the next interrupt picks up the
> completion.
>=20
> Read the status register back so that the write has completed before the
> device's handler runs.
>=20
> Fixes: 3f7bb2ec20ce ("PCI: dwc: Move interrupt acking into the proper cal=
lback")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alexander Sowarka <alexander.sowarka@linaro.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-dwc-msi-ac=
k-v1-1-f6d9f4a07134@linaro.org?part=3D1
