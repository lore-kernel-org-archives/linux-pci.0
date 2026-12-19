Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665344;
	b=mwWAB+Sun+XmhiqtQ7XilOHHbZT72wmTvMlndaFTzLo3naHYCglruhhz6/ccoeg5sF7h
	 T3kSENYfC7ASTEsa4Np4vPhsA3L4UVRAJby8emFqZDocCNDxrGPucMKGBCmGmsTk/MePz
	 T/16xwSD/Xq6z8WBpL2gAD/mPpZFH++L92M6/H0NufFAMCpei4QHqNeVC6XW0p0bRmClH
	 L+WQRzcVA6EJ7z091m5ZX1SYK9MPWhG1iiSMlgFWKKzmBi/9nj+4OMrQlDtPhZxupyzVs
	 W1OWKHGcnyqLm2BrUZNrH/TUrRVutUGKUJIzVZV34I1iXWJ9fc3Ay9nNa7GO1/5S/tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665344;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2inNTf/SnwcamKY3k7c0JMdYGU2bpX3H31P5IvGcJLM=;
	b=knYuL6LTpV//JnN2cGvCoGt3f0M1xLnrAOMW9qj6z0EZe2Rz20IlLl+3x1BfYnaUboIK
	 D8RjlMu4DGCDBjZBspd8tCXJk9JMcfhqqZm6tgvPqi4TNbHwO1cCLyggU4Vsp5CWE67DG
	 oQef6h9fob/bC3FoDQGavckYs5bkubCuIAOg2eu5l9qwGrPM/66tNAP1Cj8AxgKwRuN02
	 /DbM7mvJTYzirZzvk7DHf+TuAJ8Rtqghoj+o4ocacmjs9bel7KR5Mk0DD+YYcIHnETTyG
	 QENWUqbozTCEYqd9RoSHx4xFMj7Jx3BeRq/WTxRr+2Fw8DF50Cz6Iebqu1VrzRtOpng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlVMXHSe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D8D606A331
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 07:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlVMXHSe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8BC51F000D9;
	Sat, 19 Dec 2026 07:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797665343;
	bh=2inNTf/SnwcamKY3k7c0JMdYGU2bpX3H31P5IvGcJLM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=QlVMXHSeP4p/eMRFN0UBf41PmOIxbBb7fBEifdP6TbFCjolfRko8beEMgfpKJt9Xw
	 RUsoFccUTzlQPgTj5rEj5crjyQtcFKb5fi4jhnFl8nVYwEmy+mro+CvtCjOj+QUg6l
	 U6VTL5bVy9nJDrViiT8sGpEeKmgL1KvscUqTKioxSVs2iypq06xdhCK/7JNL/cDi7J
	 J7K2jeKdsQ2393zJT/9ibgDkC2kL8gfL3WOyEHD5sBssz169DY8mvVbwo9BhzycU6C
	 yCUy2hyDSTQSsSNq+SuQcj7XfL8zE/aDXnnavGWwc+gB4NgBItbEkF0qk+fCkUJS4O
	 Af+W5JlAb4kMQ==
Message-ID: <sashiko-outbox-279178@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/9] PCI/P2PDMA: Check PCIe Tag compatibility
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpaC1DaGllbihDQykgQ2hpZW4=?= <cchihchien@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261218072840.122022-6-cchihchien@google.com>
References: <20261218072840.122022-1-cchihchien@google.com>
 <20261218072840.122022-6-cchihchien@google.com>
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
Date: Sat, 19 Dec 2026 07:29:02 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] PCI/P2PDMA: host_bridge_p2p_tag_cap() ignores
  cpu_supports_p2pdma()
- [Medium] PCI/P2PDMA: whole-device ATS fallback skips Tag checks when
  provider =3D=3D client
- [Medium] PCI/P2PDMA: pcie_p2pdma_filter_tags() omits intermediate
  bridge Tag checks
- [Medium] PCI/P2PDMA: BDF-keyed map_types cache goes stale on client
  hot-swap
--

commit e19a6c5a7e4c6f53f0803af4f4eead85f8fe4835
Author: Chih-Chien(CC) Chien <cchihchien@google.com>

PCI/P2PDMA: Check PCIe Tag compatibility

This commit refuses P2PDMA mappings when the client's enabled PCIe Tag width
exceeds what the provider supports as a completer or what the host bridge is
allowlisted to preserve, and caches the whole-device ATS host-bridge
fallback result in p2pdma->map_types.

> diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
> index 00b9644626dad..38927aa680179 100644
> --- a/drivers/pci/p2pdma.c
> +++ b/drivers/pci/p2pdma.c

[ ... ]

> @@ -1187,15 +1189,86 @@ static bool host_bridge_allowlist(struct pci_dev =
*a, struct pci_dev *b,
>  	struct pci_host_bridge *host_b =3D pci_find_host_bridge(b->bus);
> =20
>  	if (host_a =3D=3D host_b)
> -		return __host_bridge_allowlist(host_a, true, warn);
> +		return !!__host_bridge_allowlist_entry(host_a, true, warn);
> =20
> -	if (__host_bridge_allowlist(host_a, false, warn) &&
> -	    __host_bridge_allowlist(host_b, false, warn))
> +	if (__host_bridge_allowlist_entry(host_a, false, warn) &&
> +	    __host_bridge_allowlist_entry(host_b, false, warn))
>  		return true;
> =20
>  	return false;
>  }
> =20
> +static int host_bridge_p2p_tag_cap(struct pci_dev *a, struct pci_dev *b)
> +{
> +	struct pci_host_bridge *host_a =3D pci_find_host_bridge(a->bus);
> +	struct pci_host_bridge *host_b =3D pci_find_host_bridge(b->bus);
> +	const struct pci_p2pdma_allowlist_entry *entry_a, *entry_b;
> +	int cap_a, cap_b;
> +
> +	if (host_a =3D=3D host_b) {
> +		entry_a =3D __host_bridge_allowlist_entry(host_a, true, false);
> +		return (entry_a && entry_a->max_tag_bits) ?
> +			entry_a->max_tag_bits : 8;
> +	}
> +
> +	entry_a =3D __host_bridge_allowlist_entry(host_a, false, false);
> +	entry_b =3D __host_bridge_allowlist_entry(host_b, false, false);
> +	cap_a =3D (entry_a && entry_a->max_tag_bits) ? entry_a->max_tag_bits : =
8;
> +	cap_b =3D (entry_b && entry_b->max_tag_bits) ? entry_b->max_tag_bits : =
8;
> +
> +	return min(cap_a, cap_b);
> +}

[Severity: High]
Does host_bridge_p2p_tag_cap() break host-bridge P2PDMA on platforms
authorized through cpu_supports_p2pdma() when 10-bit Tags are enabled?

AMD Zen+, modern Intel Xeon CPUs in p2pdma_intel_cpu_ids[], and guests
without a host bridge PCI device are not in pci_p2pdma_allowlist[], and
all existing entries default max_tag_bits to 8.  Since
host_bridge_p2p_tag_cap() ignores cpu_supports_p2pdma(), it always returns =
8.

On PCIe Gen4/Gen5 systems where firmware enables 10-bit Tag Requester,
cross-RP and ACS-redirected P2PDMA now returns PCI_P2PDMA_MAP_NOT_SUPPORTED,
demoting callers like amdgpu_dma_buf_attach() to host-memory staging or
failing mappings.  Should cpu_supports_p2pdma() also report Tag width?

> +static void pcie_p2pdma_filter_tags(struct pci_dev *req_dev,
> +				    struct pci_dev *cmpl_dev,
> +				    enum pci_p2pdma_map_type *map_type,
> +				    unsigned int tlp_flags, int req,
> +				    bool verbose)
> +{
> +	int cmpl, rc_cap;
> +	unsigned int flags;
> +	bool has_host =3D false;
> +
> +	cmpl =3D pcie_cmpl_tag_cap(cmpl_dev);
> +	if (cmpl < req) {
> +		if (verbose &&
> +		    map_type[tlp_flags] !=3D PCI_P2PDMA_MAP_NOT_SUPPORTED)
> +			pci_warn(req_dev, "%d-bit Tags enabled for requests but %s supports o=
nly %d-bit Tags as completer\n",
> +				 req, pci_name(cmpl_dev), cmpl);
> +		for (flags =3D 0; flags < PCI_P2PDMA_TLP_CLASSES; flags++)
> +			map_type[flags] =3D PCI_P2PDMA_MAP_NOT_SUPPORTED;
> +		return;
> +	}
> +
> +	if (req <=3D 8)
> +		return;
> +
> +	for (flags =3D 0; flags < PCI_P2PDMA_TLP_CLASSES; flags++) {
> +		if (map_type[flags] =3D=3D PCI_P2PDMA_MAP_THRU_HOST_BRIDGE) {
> +			has_host =3D true;
> +			break;
> +		}
> +	}
> +	if (!has_host)
> +		return;
> +
> +	/*
> +	 * Cross-RP routing inside a Root Complex is not architected by PCIe,
> +	 * so endpoint config space alone does not guarantee that the RC
> +	 * preserves >8-bit Tags on PCI_P2PDMA_MAP_THRU_HOST_BRIDGE paths.
> +	 */
> +	rc_cap =3D host_bridge_p2p_tag_cap(cmpl_dev, req_dev);

[Severity: Medium]
Should pcie_p2pdma_filter_tags() also check pcie_cmpl_tag_cap() on
intermediate Switch Ports, bridges, and Root Ports along the path?

Right now only the leaf provider and the host bridge allowlist entry are
checked.  When a 10-bit-capable provider sits behind a Gen3 sub-switch or
Gen3 Root Port, those intermediate ports can generate Completions with
Tag[9:8] zeroed, causing Unexpected Completions or Completion Timeouts.

Since pci_cache_tag_bits() already caches cmpl_tag_bits on every bridge
and port at enumeration time, walking the path requires no runtime config
reads.

[ ... ]

> @@ -1461,15 +1545,60 @@ calc_map_type_and_dist(struct pci_dev *provider, =
struct pci_dev *client,
>  				map_type[flags] =3D PCI_P2PDMA_MAP_NOT_SUPPORTED;
>  	}
>  done:
> +	if (provider !=3D client) {
> +		bool any_supported =3D false;
> +
> +		for (flags =3D 0; flags < PCI_P2PDMA_TLP_CLASSES; flags++) {
> +			if (map_type[flags] !=3D PCI_P2PDMA_MAP_NOT_SUPPORTED) {
> +				any_supported =3D true;
> +				break;
> +			}
> +		}
> +
> +		if (any_supported) {
> +			req =3D pcie_req_tag_enabled(client);
> +			if (req < 0) {
> +				if (verbose &&
> +				    map_type[tlp_flags] !=3D PCI_P2PDMA_MAP_NOT_SUPPORTED)
> +					dev_warn_ratelimited(&client->dev,
> +							     "unable to determine Tag configuration (%d)\n",
> +							     req);
> +				for (flags =3D 0; flags < PCI_P2PDMA_TLP_CLASSES; flags++)
> +					map_type[flags] =3D PCI_P2PDMA_MAP_NOT_SUPPORTED;
> +			} else {
> +				pcie_p2pdma_filter_tags(client, provider, map_type,
> +							tlp_flags, req, verbose);
> +			}
> +		}
> +	}
> +
> +	if (map_type[PCI_P2PDMA_TLP_TRANSLATED] =3D=3D PCI_P2PDMA_MAP_BUS_ADDR =
||
> +	    map_type[PCI_P2PDMA_TLP_TRANSLATED | PCI_P2PDMA_TLP_RELAXED_CPL] =
=3D=3D
> +	    PCI_P2PDMA_MAP_BUS_ADDR) {
> +		if (cpu_supports_p2pdma() ||
> +		    host_bridge_allowlist(provider, client, false)) {
> +			if (provider !=3D client && req > 8 &&
> +			    host_bridge_p2p_tag_cap(provider, client) < req)
> +				ats_host =3D PCI_P2PDMA_MAP_NOT_SUPPORTED;
> +			else
> +				ats_host =3D PCI_P2PDMA_MAP_THRU_HOST_BRIDGE;
> +		} else {
> +			ats_host =3D PCI_P2PDMA_MAP_NOT_SUPPORTED;
> +		}
> +	}

[Severity: Medium]
Can the whole-device ATS fallback bypass Tag checks when provider =3D=3D cl=
ient?

When whole-device ATS withholds PCI_P2PDMA_MAP_BUS_ADDR and routes
self-DMA through the host bridge as PCI_P2PDMA_MAP_THRU_HOST_BRIDGE, both
this ats_host block and __pci_p2pdma_client_map_type() guard their Tag
checks with provider !=3D client (and never check pcie_cmpl_tag_cap()).

If the device has unknown Tag configuration or 10-bit Tag Requester
enabled against an 8-bit host bridge or its own 8-bit Completer, the
mapping is still allowed and cached, risking Unexpected Completions,
Completion Timeouts, or Tag aliasing.

> +	packed =3D pci_p2pdma_map_types_pack(map_type) |
> +		 ((unsigned long)ats_host << PCI_P2PDMA_MAP_ATS_HOST_SHIFT);
>  	rcu_read_lock();
>  	p2pdma =3D rcu_dereference(provider->p2pdma);
>  	if (p2pdma) {
>  		old =3D xa_store(&p2pdma->map_types, map_types_idx(client),
> -			       xa_mk_value(pci_p2pdma_map_types_pack(map_type)),
> -			       GFP_ATOMIC);
> +			       xa_mk_value(packed), GFP_ATOMIC);
>  		cache_store =3D !xa_is_err(old);
>  	}
>  	rcu_read_unlock();

[Severity: Medium]
Can p2pdma->map_types return a stale Tag verdict after a client device is
hot-swapped at the same BDF?

The cache is keyed only by domain and BDF via map_types_idx(client) and is
never invalidated on client removal.  Because pcie_req_tag_enabled(client)
is now baked into the cached map_type[] and ats_host values, callers like
dma_buf_phys_vec_to_sgt() reuse the old entry without checking the new clie=
nt.

A hot-plugged 10-bit client reusing an 8-bit client's BDF can bypass the
Tag guard and cause hardware completion errors, while an 8-bit client
reusing a rejected 10-bit client's BDF stays permanently blocked.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218072840.1220=
22-1-cchihchien@google.com?part=3D5
