Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062053;
	b=bwRQXZoaJ7p9wguZ4YFgLi8EUJt4+yz4PpQ9onFp976cOKTaLZu5osVp+pGfssUfz3Bu
	 WnQxU2T/dmSetJL0YJA1BA6iKBq9oyTui5x9O4XCa6Jh3lZach+7xep7NkJBvAR17kKMR
	 d9s1ImjWQVeLHvCbG+LxESOHqbV8M0URknTpU6B2gXof9NVVEmcDq0xPyXZ9iIs4KuMBG
	 n64u45CmrTgWcjJNpxWjxyIsrChWNEOSG+ulj9/uvmKMKX53B/IoIgaGacWh9t6goIs4D
	 PA8v44NAkMLtURcpr95KDgVfDZKMX4fhlfnm90aF0xkqCxtGWC0Z9qbDGYN39/ueqdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062053;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k/UOWlGpMSS7rVkNFU91QL3LxjXppqt+BzYr5Px1Muw=;
	b=aw/MzVxRCPqpoLk8yXDOsk2rxEThBDdEPJoG+JOqi0ShTBmKovbyjDdQrLnvM4Rfol0r
	 Mf/g6X+A0/MI8eWmnG3yAfxzL/dSE0pebWCQdrvYehDgyOs4ZTn9IriqnJbMd+QkxAZGk
	 upsnTLgEZOw/y+xMXMzITT9RDulM2I80mhq0jv1mlmCy6Vm/eZP3w5VDEiSdQKeHK3kyi
	 bJ1Bj8s5DCiSWcU2cfxn8IMW6DtqID5QAO65SFuCJkGlzZrTrgpQUM4dFDPUM6+l2segp
	 tEpQ75AFKEPttMGqZ217zt04a6HUtltatgh3H3rcBGZigkb30S1dxfF0kkzHdBDfJVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VtZ1XFxS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C38606A31A
	for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 07:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VtZ1XFxS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A6FC1F00936;
	Sat, 12 Dec 2026 07:54:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797062053;
	bh=k/UOWlGpMSS7rVkNFU91QL3LxjXppqt+BzYr5Px1Muw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VtZ1XFxSfoLGrUVO0a6a2VMUFwQjjS/V5qAWNRR2tSDukbM7fn81ndhHQDZ/hWC7H
	 8Rm0wIPVM71/IpI1E7dgMA1KlRMeRxnyD4NPKdRzk9A3Y/FjxyiFE5ZS6xoT+vu6SF
	 wDUTfRznFyLmYuYRl+nI6Zy1Dn8kp9lLQnRBSfE7fy/TjU1s0Mi7E14Cgn45rwBhm9
	 WZKEqMiN+Sr9A4FW8OxnuvKT6d8M5ZSJ3cWnVJgU+zYq8V+XGTRUWicQUqrwTu5u7X
	 2jaYwmZUuzQvJCGyWayTSYRONp4Fdp/PdMTuO+30oPecVJlErxpdjBwndwTGiHes5l
	 CWSFvj7gUa8Gg==
Message-ID: <sashiko-outbox-265182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: cadence: Allocate ep->epf before publishing the
 EPC device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261212074209.3139790-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212074209.3139790-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Sat, 12 Dec 2026 07:54:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: cadence: unordered epc_set_drvdata() and max_functions
  stores
--

commit 733df8e928f7e101876c0eed096954e89ffd3337
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

PCI: cadence: Allocate ep->epf before publishing the EPC device

This commit moves the "max-functions" property read and ep->epf allocation
in cdns_pcie_ep_setup() ahead of devm_pci_epc_create(), then assigns
epc->max_functions right after epc_set_drvdata().

> diff --git a/drivers/pci/controller/cadence/pcie-cadence-ep.c b/drivers/p=
ci/controller/cadence/pcie-cadence-ep.c
> index eda5e2da90db8..1e3d799c08287 100644
> --- a/drivers/pci/controller/cadence/pcie-cadence-ep.c
> +++ b/drivers/pci/controller/cadence/pcie-cadence-ep.c

[ ... ]

> @@ -708,13 +716,7 @@ int cdns_pcie_ep_setup(struct cdns_pcie_ep *ep)
>  	}
> =20
>  	epc_set_drvdata(epc, ep);
> -
> -	if (of_property_read_u8(np, "max-functions", &epc->max_functions) < 0)
> -		epc->max_functions =3D 1;
> -
> -	ep->epf =3D devm_kzalloc_objs(dev, *ep->epf, epc->max_functions);
> -	if (!ep->epf)
> -		return -ENOMEM;
> +	epc->max_functions =3D max_functions;

[Severity: Medium]
Can the stores to epc->dev.driver_data and epc->max_functions be reordered
here?

devm_pci_epc_create() has already published epc with driver_data set to
NULL and max_functions set to 0.

Before this patch, the out-of-line of_property_read_u8() call separated
the two writes.  Now epc_set_drvdata() and the epc->max_functions write
are adjacent plain inline stores with no lock or barrier, so the compiler
or a weakly-ordered CPU (such as arm64) can reorder them:

CPU0                              CPU1
cdns_pcie_ep_setup()
  devm_pci_epc_create()
  epc->max_functions =3D ...
                                  pci_epc_set_bar()
                                    pci_epc_get_features()
                                      pci_epc_function_is_valid()
                                    cdns_pcie_ep_set_bar()
                                      ep =3D epc_get_drvdata(epc) /* NULL */
                                      &ep->epf[fn]  <-- NULL pointer deref
  epc_set_drvdata(epc, ep)

Because pci_epc_function_is_valid() reads epc->max_functions locklessly, a
concurrent pci_epc_set_bar() can pass the check while epc_get_drvdata(epc)
still returns NULL, causing a NULL pointer dereference in
cdns_pcie_ep_set_bar().

Holding epc->lock across epc_set_drvdata() and the epc->max_functions
assignment would serialize them against the epc->ops callbacks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212074209.3139=
790-1-yuanfuxie@stu.pku.edu.cn?part=3D1
