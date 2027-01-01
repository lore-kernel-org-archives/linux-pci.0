Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835141;
	b=KkW3BPnpNAf6DYbPzFhFf0kzMaBn1Jp3zTSYwtQ2422jI+7z6YJXpG91xNxBywSkse3z
	 gvJ5sqw69wcCHHeZVSjabVKrQmZLU2r33//PMrUbMlTP9vD4d2Aav4HO0zTCZP2FaWs0D
	 KbXRk4rhf7IsYU1jot11gc5IeuA10dJUbECs1OLuY8ChP8lw5ACJQQx7dkynrncXpssNL
	 movI8YZkCkqVbhxk5V9AmXgTJ76HM2rz5UssDKkFSB5fnFlw2v/HOZeHYgTSphxT2caNL
	 nyJLwV/3w3I+wQFkcwOx7D9zDdi750+e1Zo7vKRvBL/OY0R648GlLPN4hixHo++KN8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835141;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DvNfzFeeYVp8kAks+01f2kKt14t5D/M2/bmeLi/9uzs=;
	b=VeiqBzTWQgBMW+BqJK9hVIQnBpirwiwXzWhtvWyZPnft5IWMovu9TD8CjhVby74k8Lax
	 fg6AwYmnT2JwxxJN5SKWsQ5nZ+lDUmiHFkBLldyqWWRYtx0Vw2lqkoMaxDe1tKSjnCrLs
	 12w0xVa8L1uCZacmdnRpxOd9mNSFoyvamSuU8uuNqSntJnwYtKfcLYhUAWQBMpiZjfA8L
	 HgpFZ32TDyZMZ6d23/5LDvUz0zTPbu59iEtLzX3OgUmhEI4zsJREzZvBuxjeshovAFiJ1
	 p9WKQxPc+FwBJ4Zwafu0dfzZr8RH3Xtu+V5OeO8OXMULRNYDh9BXGsE1ubbfBAMR6xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7KcqxXG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8854F606A683
	for <linux-pci@vger.kernel.org>; Fri,  1 Jan 2027 20:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7KcqxXG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFE121F000CA;
	Fri,  1 Jan 2027 20:25:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798835141;
	bh=DvNfzFeeYVp8kAks+01f2kKt14t5D/M2/bmeLi/9uzs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=A7KcqxXGKI/396qwa4IsPNgI4ROjZh7SG6i47K9KFvHHKLvuuJuA14uTl5eDN8hMY
	 6JNIcoI5lTtSks0h+JHS3GieVY6VxeqCQIeA6RG44ebISAKfY10+Cb887t9UPUeYah
	 7o1QMU6BYgxW1764EplXiHs208C7zMsqMUK2rIFB2vtUmjzkuQ1hrefl+LM3+X+eKW
	 KBXni1g1I0beg5GJYDzVD2VrrN5NG6JsWonQSmJppZZ8SDSpg4CfLSSyo+u9QuW0CJ
	 S+RQ+4yZBlTV5BNUTCImDJ+GR7BY655K04BpOrbFhFfQBYpYdkGmnsqyCy4J1TERBz
	 4QQRmkgOOeoAw==
Message-ID: <sashiko-outbox-294991@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: Make block_cfg_access a standalone bool in struct
 pci_dev
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20270101201947.1947598-2-rathodpriyank@google.com>
References: <20270101201947.1947598-2-rathodpriyank@google.com>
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
Date: Fri, 01 Jan 2027 20:25:40 +0000

> In struct pci_dev, block_cfg_access is a 1-bit bitfield sharing a 32-bit
> word with is_busmaster, broken_parity_status, msi_enabled, msix_enabled,
> and state_saved.  pci_cfg_access_lock(), pci_cfg_access_trylock(), and
> pci_cfg_access_unlock() only hold pci_lock when updating
> block_cfg_access, whereas those sibling bitfields are updated without
> pci_lock.
>=20
> A concurrent read-modify-write of a sibling bitfield can race with
> pci_cfg_access_unlock() clearing block_cfg_access and write back the stale
> value, leaving block_cfg_access permanently stuck at 1 and deadlocking
> subsequent pci_cfg_access_lock() or userspace config accesses in
> pci_wait_cfg().  Conversely, racing with pci_cfg_access_lock() or
> pci_cfg_access_trylock() can clear block_cfg_access prematurely and
> trigger WARN_ON(!dev->block_cfg_access) on unlock.
>=20
> Move block_cfg_access out of the shared bitfield into a standalone bool in
> the existing padding hole after supported_speeds (no change to
> sizeof(struct pci_dev)), and pair WRITE_ONCE() on updates with READ_ONCE()
> on lockless readers in pci_wait_cfg() and
> pci_bridge_secondary_bus_reset().
>=20
> Fixes: e04b0ea2e0f9 ("[PATCH] PCI: Block config access during BIST")
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101201947.1947=
598-2-rathodpriyank@google.com?part=3D1
