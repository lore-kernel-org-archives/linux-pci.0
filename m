Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753152;
	b=YStOBUb9OJwaWBbsAh+hPCqTuhOHysmiUV+uiVcZkXJ47DQAk0t350oRK2Mwj0VT2rbk
	 Wrvv5jt/OcETNaXCW7R/ONea2HRcCLK3oFqKT0ywBPvfpnVNNizHOoqxWbzXoFyv2XotX
	 DNvb3WSRcqUyqaKlpJLXuJAkRV7zKY/sKP0DSsTwct1eCdNHqOxRvZOXSxuVTNPFV6yYk
	 hl6EviYQWVWUDBAvyCMzq9+gp75cqHFOs5Uumnn9UVp9IflTaO8muQS54F/e5wJzaWz0M
	 5hvsfSVTKQ2WCvquLG1FWu5Yeqiupo/VhZvggYKkLXOk5d2JFUfwDxkcN13Mod8i8eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753152;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pYtEfDtylS2hG10YldcK73lVKv+KfERVyn19FEUlABU=;
	b=4UDwyHAVQpJhvnq607pgaLfykrQ4vntmu0+6BImloclSE2vmOM4j4O7OFpZD7bb/K6S8
	 cn/qI9/70+WfdA7jAz7Px4xjMgf0ZAmjCxeoKfTQXZvuV6NfsqJ040gEzHK9D1vz4b0E5
	 /T2nALb0o7E53L+7dykRSUHih1QYPfVNS7YEXqxbaw5GUJJBwFbytoevUoh5PTcA8kgxe
	 v88fPTs8h/NFlsF+gLiSvclllzmsXgdGAQbcRvdoy5h2CboSJUBuu9AugEA6Fj7X47AXj
	 krenEoSlzkWNoCrHgWLMOH9Q3Ydxxxmrzh1Sx8FLmWsabZdwY2MLJqcbyHUcA1KAQUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XEvZWlZn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 004E3606A688
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 21:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XEvZWlZn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 681D21F000D0;
	Thu, 31 Dec 2026 21:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798753151;
	bh=pYtEfDtylS2hG10YldcK73lVKv+KfERVyn19FEUlABU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XEvZWlZnisDblRjfqYNZYT9dzCni+5gyQC36f24PkkhQg65YgjkEoLCSJFyyr9uay
	 bOHgIyvV1iI/PMkLrIFjzivFG0dK7fBdReVCMlhV4/aV4gQlftV+Am0/esb/+oo+xD
	 b+AwSOHY6Y9mJsQRsSrjRUt3G0muO/HJ0VgKrfB/pDDPy8awbSyDHo6bwpJkOTrqtz
	 P99E6Pusl5htO65CH8Apjzn7oo9YsNLnBGV++tWJ+t4upD+gvJ06ifYZVynFLu7m7K
	 e/UBvc1mU1ySp9guztcVyyxtnJeY+LS8B2m8XLKegWsjDTPK7XM9gQ+jLKN+Zh5Pmg
	 LbXTWo/HOoAeQ==
Message-ID: <sashiko-outbox-294283@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: pciehp: Don't add devices while the port is being
 suspended
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hugo Sales" <hugo@hsal.es>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261231-pciehp-no-hotadd-in-suspend-v1-1-f177211a5855@hsal.es>
References: <20261231-pciehp-no-hotadd-in-suspend-v1-1-f177211a5855@hsal.es>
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
Date: Thu, 31 Dec 2026 21:39:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: pciehp: data race between READ_ONCE(ctrl->state) and plain
  writes
--

commit 533047a98bf0104d05795a546cbe1df90fc6d5f6
Author: Hugo Sales <hugo@hsal.es>

PCI: pciehp: Don't add devices while the port is being suspended

This commit adds ->prepare() and ->complete() callbacks for PCIe port
services so pciehp stops adding new devices while a port is suspending and
waits for an in-progress hot-add to finish before continuing the sleep
transition.

> diff --git a/drivers/pci/hotplug/pciehp_core.c b/drivers/pci/hotplug/pcie=
hp_core.c
> index a25fbd9954247..3eb3794b749c0 100644
> --- a/drivers/pci/hotplug/pciehp_core.c
> +++ b/drivers/pci/hotplug/pciehp_core.c

[ ... ]

> +static int pciehp_prepare(struct pcie_device *dev)
> +{
> +	struct controller *ctrl =3D get_service_data(dev);
> +
> +	mutex_lock(&ctrl->state_lock);
> +	ctrl->no_hotadd =3D true;
> +	mutex_unlock(&ctrl->state_lock);
> +
> +	if (wait_event_timeout(ctrl->requester,
> +			       READ_ONCE(ctrl->state) !=3D POWERON_STATE,
> +			       5 * HZ)) {

[Severity: Low]
Does this lockless READ_ONCE(ctrl->state) introduce a KCSAN data race with
plain writes to ctrl->state?

While pciehp_prepare() waits for POWERON_STATE to clear outside
ctrl->state_lock, pciehp_enable_slot() and the other transitions in
pciehp_ctrl.c update ctrl->state with plain writes.  This triggers a KCSAN
data race during concurrent hot-add and contradicts the @state_lock comment.

Using WRITE_ONCE() for updates to ctrl->state and updating the @state_lock
comment in drivers/pci/hotplug/pciehp.h would keep the lockless read paired
cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-pciehp-no-=
hotadd-in-suspend-v1-1-f177211a5855@hsal.es?part=3D1
