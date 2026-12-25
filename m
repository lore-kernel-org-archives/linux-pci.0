Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183879;
	b=tDrzshI9gCB4a2OdypjlVoSbJPOGcstvVRJZRI+prAtSoLopIL6FIH62Gvrhtteiolvh
	 YHQXcau7SOEBcrGoupF64o1Xv4A7sZoy93FzqEqLaf/zdyqs2Jw6uurr4CByRb3MslCDW
	 5IywAC0ilItUV2H4Q7V6U9IDEdsaSVRNlt+gzFPW7IpsAfCkNLPELTeIrxswBAjiJf6dm
	 dCAJ6JumruhYvFXKlCitDwX7OmCl0XU3KqYFIx2AvIG+d2qukN+amSULnwpaDcoswKeue
	 J55AW9IDJvPvsKyFgKQVN2eWAhu6EjwaX1AOv1CHM3OqpLd3TIx7yKffqM+El3UqOfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183879;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4dDoKALS4rtuo8j5lFo98UVujkUxxBlCHyFuTM0IscY=;
	b=vK1RoK4zyq7/IYvtfyIz6o0Zol3CAC6RySeUpKXqEcmR7eQbC8Ro9yKJ2rmkKxsYAQ3z
	 GoDAqvbhLyokYMe6GL/RaoxP/diFa8aQewcpzywVXAoFvmHCXCnq85JVE9JSqJq7/psDs
	 qsHBaw5FT3MFCyqyGBB5Za//exc4pnNHjPExt5SfmYJezAJW9JkK2QL0JjMtjbea76HqC
	 zPDzLhkPfJ+p3OVqCLHncwSpj2FvPk5RQ5YpRCezwZ+O+MUA23ovelLe92PqBwd1Sv+X/
	 6xTJrxIC762zCGeSf8dagc0DJAzGLNLmQvVtl8uxk9yGKp2nkHL2lYVTTEhB/xSd7mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUqssG8q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9419C606A321
	for <linux-pci@vger.kernel.org>; Fri, 25 Dec 2026 07:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUqssG8q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1869D1F000DE;
	Fri, 25 Dec 2026 07:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183879;
	bh=4dDoKALS4rtuo8j5lFo98UVujkUxxBlCHyFuTM0IscY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YUqssG8q+UEbFnUgH3TDf0I1j1DWi/nhIAoi5bBPdbKC4oFMM1GVoKwFYkNSOPa3G
	 peDpoLegEZHd7+jtUozNThKpf58fd9YFdZMXEAICIIHT6IexPGhV7PWJgJlmCxGD1u
	 Qf/n5Z6bZKjCNKJiGeLVZTdr8PIiVXjI81atFawlyWV2YIwlOx0js7fS9nsQhaxp1T
	 Aw8Iu/ziPdTLZlIDdsOf8qIcMi0lQ17bMWYvhwCf62dtTcA6Zg+tHLhxzFN3qKZMZM
	 QhdceItHJTlFetnKd6J9li331UjXQ+T2lIDYrd1NdOSmjaawzvED5FpMZAkguO9tHU
	 N34B90GGAMRNg==
Message-ID: <sashiko-outbox-287988@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/9] PCI/P2PDMA: Check PCIe Tag compatibility
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpaC1DaGllbihDQykgQ2hpZW4=?= <cchihchien@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261224073101.757570-6-cchihchien@google.com>
References: <20261224073101.757570-1-cchihchien@google.com>
 <20261224073101.757570-6-cchihchien@google.com>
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
Date: Fri, 25 Dec 2026 07:31:18 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] PCI/P2PDMA: host_bridge_p2p_tag_cap() ignores
  cpu_supports_p2pdma()
- [Medium] PCI/P2PDMA: un-ratelimited pci_warn() on user-reachable Tag
  checks
- [Medium] PCI/P2PDMA: pcie_p2pdma_filter_tags() omits bridge and Root
  Port checks
- [Medium] PCI/P2PDMA: stale BDF-keyed map_types Tag cache across client
  hot-swap
--

commit c2103174e905da0f4b79e74f7b94f53ea54c750f
Author: Chih-Chien(CC) Chien <cchihchien@google.com>

PCI/P2PDMA: Check PCIe Tag compatibility

This commit rejects P2PDMA mappings when the client's enabled PCIe
Requester Tag width exceeds either the provider's Completer Tag
capability or the host bridge's supported Tag width on
PCI_P2PDMA_MAP_THRU_HOST_BRIDGE and whole-device ATS paths.  It also
caches the whole-device ATS host-bridge fallback result in
p2pdma->map_types.

> diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
> index 00b9644626dad..54ee8f554da31 100644
> --- a/drivers/pci/p2pdma.c
> +++ b/drivers/pci/p2pdma.c

[ ... ]

> @@ -1187,15 +1189,132 @@ static bool host_bridge_allowlist(struct pci_dev=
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
Does host_bridge_p2p_tag_cap() regress host-bridge P2PDMA on platforms
authorized through cpu_supports_p2pdma()?

Host-bridge P2PDMA is enabled by both cpu_supports_p2pdma() (covering AMD
Zen+ and listed Intel Xeon CPUs, including passthrough guests without a
physical host bridge PCI device) and pci_p2pdma_allowlist[].  Because
host_bridge_p2p_tag_cap() only consults __host_bridge_allowlist_entry()
and every allowlist entry leaves max_tag_bits at 0, it always returns 8.

On PCIe Gen4/Gen5 servers where firmware enables 10-bit Tags on endpoints,
cross-Root-Port, ACS-redirected, and whole-device ATS mappings now fail
with PCI_P2PDMA_MAP_NOT_SUPPORTED (causing dma_buf_phys_vec_to_sgt() to
return -EINVAL), and cpu_supports_p2pdma() platforms cannot opt in.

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
> +	if (rc_cap < req) {
> +		if (verbose &&
> +		    map_type[tlp_flags] =3D=3D PCI_P2PDMA_MAP_THRU_HOST_BRIDGE)
> +			pci_warn(req_dev, "%d-bit Tags enabled for requests but host bridge r=
outing to %s supports only %d-bit Tags\n",
> +				 req, pci_name(cmpl_dev), rc_cap);
> +		for (flags =3D 0; flags < PCI_P2PDMA_TLP_CLASSES; flags++)
> +			if (map_type[flags] =3D=3D PCI_P2PDMA_MAP_THRU_HOST_BRIDGE)
> +				map_type[flags] =3D PCI_P2PDMA_MAP_NOT_SUPPORTED;
> +	}
> +}

[Severity: Medium]
Should pcie_p2pdma_filter_tags() and pci_p2pdma_ats_host_map_type() also
validate traversed Root Ports and intermediate bridges along the P2P path?

Both functions only check pcie_cmpl_tag_cap() on the leaf provider and
host_bridge_p2p_tag_cap() on the bus-0 host bridge.  With max_tag_bits=3D10,
a 10-bit path through an 8-bit chipset Root Port or non-PCIe bridge still
passes, risking Unexpected Completion errors or Tag aliasing.

Because pci_cache_tag_bits() already caches cmpl_tag_bits on every
enumerated bridge and Root Port, checking the traversed path can be done
without runtime config reads.

> +static enum pci_p2pdma_map_type
> +pci_p2pdma_ats_host_map_type(struct pci_dev *provider, struct pci_dev *c=
lient,
> +			     bool verbose)
> +{
> +	int req, cmpl;
> +
> +	if (!cpu_supports_p2pdma() &&
> +	    !host_bridge_allowlist(provider, client, false)) {
> +		if (verbose)
> +			pci_warn(client,
> +				 "cannot be used for peer-to-peer DMA with %s: ATS is enabled for th=
e whole device and the host bridge is not allowlisted\n",
> +				 pci_name(provider));
> +		return PCI_P2PDMA_MAP_NOT_SUPPORTED;
> +	}
> +
> +	req =3D pcie_req_tag_enabled(client);
> +	if (req < 0) {
> +		if (verbose)
> +			dev_warn_ratelimited(&client->dev,
> +					     "unable to determine Tag configuration (%d)\n",
> +					     req);
> +		return PCI_P2PDMA_MAP_NOT_SUPPORTED;
> +	}
> +
> +	cmpl =3D pcie_cmpl_tag_cap(provider);
> +	if (cmpl < req) {
> +		if (verbose)
> +			pci_warn(client, "%d-bit Tags enabled for requests but %s supports on=
ly %d-bit Tags as completer\n",
> +				 req, pci_name(provider), cmpl);
> +		return PCI_P2PDMA_MAP_NOT_SUPPORTED;
> +	}
> +
> +	if (req > 8) {
> +		int rc_cap =3D host_bridge_p2p_tag_cap(provider, client);
> +
> +		if (rc_cap < req) {
> +			if (verbose)
> +				pci_warn(client, "%d-bit Tags enabled for requests but host bridge r=
outing to %s supports only %d-bit Tags\n",
> +					 req, pci_name(provider), rc_cap);
> +			return PCI_P2PDMA_MAP_NOT_SUPPORTED;
> +		}
> +	}
> +
> +	return PCI_P2PDMA_MAP_THRU_HOST_BRIDGE;
> +}

[Severity: Medium]
Can an unprivileged user flood the kernel log through these un-ratelimited
pci_warn() calls (and the two matching ones in pcie_p2pdma_filter_tags())?

pci_p2pdma_distance_many() bypasses the map_types cache and is reachable
with verbose=3Dtrue from unprivileged userspace via DRM_IOCTL_XE_VM_CREATE
(xe_vm_create_ioctl() -> ... -> xe_has_interconnect() ->
pci_p2pdma_distance()).  Using dev_warn_ratelimited() avoids log flooding.

[ ... ]

> @@ -1461,15 +1590,51 @@ calc_map_type_and_dist(struct pci_dev *provider, =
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
> +			int req =3D pcie_req_tag_enabled(client);
> +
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
> +	    PCI_P2PDMA_MAP_BUS_ADDR)
> +		ats_host =3D pci_p2pdma_ats_host_map_type(provider, client, false);
> +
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
Could a hot-swapped client reusing the same BDF hit a stale Tag verdict in
p2pdma->map_types?

p2pdma->map_types is keyed only by domain and BDF via map_types_idx() and
is never invalidated when a client is removed.  Direct
pci_p2pdma_map_type() callers such as dma_buf_phys_vec_to_sgt() read the
cached map_type and ats_host in pci_p2pdma_map_type_tlp() without
re-checking pcie_req_tag_enabled(client).

If a 10-bit client replaces an 8-bit client at the same BDF while the
provider remains bound, the cached entry bypasses the Tag width check,
risking completion errors or Tag aliasing; in the reverse direction, an
8-bit client is permanently rejected with PCI_P2PDMA_MAP_NOT_SUPPORTED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224073101.7575=
70-1-cchihchien@google.com?part=3D5
