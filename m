Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278082;
	b=fTdGcYu9yBWQI0VPQk8YIuKYZusYj7pt3/oCRMaQs7FRNybrwDKHxYwzmbKbGO7OJG1+
	 v1H3EW6F7vigyq/JJ1xtGxxVx6S/NuZr+kB9+48ibkaNI9qwdLCHN4DFOnl7EPq9eD3km
	 cvPD1tnqH8TKRdTPexTcZgYedGZcBUx4W4/aWW38B1OZJXJmO2k3PQf38/Bd+th6RVOsE
	 9S9m76hezEdvV7e3JgdvcsYz/Y7lH0q3z312uHwnUkTLWFWXLyxa1WObpV8npMfeE4MDs
	 PZqLb2tL8u1Rki63cJ9wAHs+ytq5rBgnh9Uvush7PfCVnIY7TU3H4rGWopEVRG2tMvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278082;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8YUlBvzie6tuVx3YUu3F8eyI58KnZperV4by2M4OTMg=;
	b=GPc/5UDFp5GbAB8EggVqNXwBVPhzSa+x9Z4pr1KBpuTfm6/R+FMyLcn/wrh+VV9Xwq7H
	 l8MGr1HkQj8UFqeFrZhowm7wFCSt2/P8Kv7fXYmlYRaPRyXr9Kg/+CjItQ5oKnUrSH2uV
	 FAbBYtqyTjB4k+sxDeL2NQM6wELhbrbjBPVonZ7dZaOMdswlZL0y0rOiwgfbch+cqghGr
	 fji8y2TFUAv97OM7TtqnwtF9AlV1VJy8Erf5Opm+nhq2ap6c+TQ2mOiSS+pw6IfmYzkqQ
	 g28yaSCxzWIhos1LFuu2hwWyn855Pzcu0Jv4pV4ZPS+Z76m3//l2gHUM5ECOQ5BloTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlQr3fNc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5509D606A31F
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 19:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlQr3fNc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C77CC1F01569;
	Mon, 14 Dec 2026 19:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278082;
	bh=8YUlBvzie6tuVx3YUu3F8eyI58KnZperV4by2M4OTMg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UlQr3fNcBdswyjZ+Da7zDLQYdz4F+tcxBUgf2GYsSh+Pp94t8qeiqns06B0RCu8sH
	 MpDWey56SZ492RkGDrxd3GiWJTflRnbJFOfVkYrzOd+dWNulGdG5LJMUqyRhKL3Nbi
	 tZ4f4T6uuszz7yTbAUFRoqXvnKW+2CMSuMUwZNLkkYp4aOqUQt6pnVXdxWFQv18QxL
	 wqbciYOGo26/IfBsH4U6J9rFOz8DQKMbsHmQDnj6bHhEkKRaefUSTJXRTLCz+Cn1ei
	 6pYsyMcaEXrl4mph1/2LfJ+hXDPFRC00AeKAEyI3fCQQvvvIFsRx4QDKCuWFfYP28t
	 Q0pUBpoNacRpA==
Message-ID: <sashiko-outbox-269384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/16] PCI: Do not release resources with children in
 pci_release_resource()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>, linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214193310.1954-10-ilpo.jarvinen@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
 <20261214193310.1954-10-ilpo.jarvinen@linux.intel.com>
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
Date: Mon, 14 Dec 2026 19:54:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: missing Fixes trailer for pci_release_resource() bug fix
--

commit eb92f8dc53560eb23b7c0b72bd6243a40db8b374
Author: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>

> PCI: Do not release resources with children in pci_release_resource()
>
> pci_release_resource() releases the resource using release_resource()
> which detaches the resource from the resource tree together with its
> descendants. The descendants remain attached to the released resource
> and keep their addresses. Once the resource is assigned elsewhere, the
> descendants may end up outside of their parent, corrupting the resource
> tree.
>
> None of the callers wants that. pbus_reassign_bridge_resources() only
> releases bridge windows that have no children. The BAR resize rollback
> releases the children before releasing the resource itself. The BARs
> released before BAR resize, however, are released even if they contain
> regions requested by a driver, and the resize may then move such a BAR
> from underneath those regions.
>
> Use release_leaf_resource() in pci_release_resource() to return -EBUSY
> if the resource has children. Remove a BAR that cannot be released from
> the saved resources so that the BAR resize rollback leaves it alone, and
> fail BAR resize if it is the resized BAR.
>
> pbus_reassign_bridge_resources() checks for children without holding
> resource_lock, so a child may still appear before the release. Remove
> such a bridge window from the saved resources too so that the rollback
> does not release the resources underneath it.
>
> __assign_resources_sorted() releases the resources it assigned when
> rolling back an assignment. Nothing can be assigned underneath them yet,
> so the release is not expected to fail. Should it fail anyway, keep the
> resource assigned like the resources that do not need to be released.
>
> As the release can now fail, log both outcomes.
>
> Signed-off-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>

[Severity: Low]
This fixes pci_release_resource() detaching resources with children and
the unlocked res->child check in pbus_reassign_bridge_resources(), both
introduced in commit 8bb705e3e79d ("PCI: Add pci_resize_resource() for
resizing BARs").  Should this include:

  Fixes: 8bb705e3e79d ("PCI: Add pci_resize_resource() for resizing BARs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214193310.1954=
-1-ilpo.jarvinen@linux.intel.com?part=3D9
