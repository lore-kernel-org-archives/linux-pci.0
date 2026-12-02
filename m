Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246850;
	b=o1tO4Cz0j9PgvkM9abovUMs/wH7lwPBrK7c0D8ary0w+rzxY7b7vc/ddu6BwGid522Un
	 robyDG6RdeuINjBq1Obqoj+brVeik6+u3JNSpxUuhhQpxgM5hwJ7ResfFj8ELEuNCGHG1
	 m4w+IMze0TzHbPDlqoa4kbVaRAteiKQvmST/IoEiFTRMN2YbxFj1XZ7PFGCeameJCjzE2
	 At0+YEfOL/m/k4WgHC+gUe16FAGdSs/0eOsvXAuNPzegsEPpELskBXzf4FKjFF6fUybUN
	 yJ0epquAgVRMy0IahJyx+keM0JwLFB0rGqH89LQK5Tn+YOTzWThM9a4bsJvNe5lmshw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246850;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ZLFfKCmT4dRH8/ss9tbAelV9spawqVc4u5367Pj8pcM=;
	b=4do1+lo06HmAePJCIallq3BLzJIyEGUGSXrTww32KvJFjTd66SduA8285BsS4KRpDgfB
	 JVEaSVO0bv7+snSImsmIKyrXmxalDcStm9W3L2LWkC8bIjR6vDnL6oQcMFUtsR5StJFGp
	 9sXf76k5+KptswuP1Vb/Ji1NX8jbyfcq7tf2lEg/aq7TWByOwTpxdCuQmScIyEfNvkYal
	 li9qWBCyB2vCGxyY7bv/Kly98w9erykYLjq4DCK0ea+bY91E9C4LM09xEd2OfNsz4XRre
	 cax/iyKmW3bYIViCzbqUzxQGrLL3DYylsUJtgyEEhH0+nK+x8RZGGsIhZDehcXNhbgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K82LPgk8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7174606A322
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 21:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K82LPgk8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 416E21F00893;
	Wed,  2 Dec 2026 21:27:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796246850;
	bh=ZLFfKCmT4dRH8/ss9tbAelV9spawqVc4u5367Pj8pcM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K82LPgk83zso9Ue0PziUPSi/FKFnTbiy6l1PJod1W99/Jk5RdQ/cVblySxdmEytAj
	 K6NtvY0UVVweE376lqjjyVBenV/NlwotxA94z35HiOkCPlqZwqm42+1LI0Bh4NCUbr
	 7tS4ljpdRijSMMGga0Qu5cgWzIhAV+6BcQQNt9Jmy4b4rsexTc33ESd7qhieGihNWd
	 DKAfw48Zc6mMXbnaHd+GHlf51VrFWh8h57FXRGJ2K80ZyWNPEeMlz3K+uOB7y12EBR
	 AaZS6v522fu8qu+dc9lINI3hKfT5mV9Orh6guSbN31BUke3oeLmlMXTrKflzyUV4DC
	 OHwEQHvE2sStQ==
Message-ID: <sashiko-outbox-246646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCHv4 1/3] genirq: Add disable_irq_noflush()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keith Busch" <kbusch@meta.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261202211611.1523977-2-kbusch@meta.com>
References: <20261202211611.1523977-1-kbusch@meta.com>
 <20261202211611.1523977-2-kbusch@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 21:27:29 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> From: Keith Busch <kbusch@kernel.org>
>=20
> Drivers that switch between interrupt and polled completions don't need
> the mask write flushed to the device; the disabled state already
> keeps their handler from running and a late interrupt is replayed on
> enable. Add an optional irq_chip::irq_mask_noflush() callback, falling
> back to irq_mask(), and disable_irq_noflush() to mask through it right
> away rather than lazily.
>=20
> Suggested-by: Thomas Gleixner <tglx@kernel.org>
> Signed-off-by: Keith Busch <kbusch@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202211611.1523=
977-2-kbusch@meta.com?part=3D1
