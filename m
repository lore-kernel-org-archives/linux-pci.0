Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844552;
	b=kc3ULeMcSjsDARXlkBTAMHrWBRtqFYNZJXxHYXV17uQRC4ZYry6lLaZscsGhfzM2l7XC
	 4uKqs6+ni5MmDCQxvoqxI1bspPd0C33QloG/SyRRjWWo3wEW+RfpeWF4zcF9fVTQkWn7q
	 clBig27Re8/g3KDcb1J0RjqR9sCEEVd8a4GXzsx6pUbWBqaubb9PjPIJoSIibc5KdCkHy
	 scPgAfIm83ygDcKaeUsc52GA3TDyCj16Q7J+XtBMYJK9BvZ5GMnKExWoVDqbmmDHa7WDY
	 90g2ONf5cpu3GYBVQcezZkmXIaQEV3nk8SPoBB/XUg81pF2rd4hQGGDYHvPaG+DERKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844552;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Az+tYgeJx7P5Xni2R0KrEENjnQpi89+4c3ZDMwIyR4o=;
	b=BR7GNRByZLRACw93o42p/d/AlHC+M5y6vV1iQFcmOX30vL+COo81CbLGKr0MncqB18oj
	 dc1lwsSzxqfclwzTvPEM6+h5QfkTwJ6L9SpvshhejvAFEnA00fUlfru073h02lZh09UBC
	 ec4rTk3FIasE25G5/MzeytusuLgQB3VGS5XyjqMXPqlklU+PpJHqZlB06Njeiw+BMvqi1
	 kv3VOM5Q3zkKeI4HZX9mo+YsGm7dpHPnHIYo2z2kTgA4gNSHNBMhKFQaY1CjpD3x6tJ1D
	 Je6swkEAr8DftSKQ5PSI6vVAPBB2MAM5eFGu3gdF0C5Em6GAexAmVkIMFaIFHN7Llww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4fQWGOK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11077606A31A;
	Wed,  9 Dec 2026 19:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4fQWGOK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 628471F00936;
	Wed,  9 Dec 2026 19:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844551;
	bh=Az+tYgeJx7P5Xni2R0KrEENjnQpi89+4c3ZDMwIyR4o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F4fQWGOKUh8iGShgYcrZu5j7tOxZkPMyHVGoP8WT9SKWwv7PyrQVfjcqTTo9qdr6M
	 +IsYeoazukNtnuG1TvR94sL9urqOB25x8ErcpWt6FJYiQ7/K/yr0S/MqdI3qFgc1td
	 i9n5jWvNDx+fZk9kzR/E6BKKiZauHvsD0robkQJZ7TH4H108FbkUReDGvCcDSmF+Qy
	 MonYcs0Q/HtCXPzgDZ2LepJUXFZ1RZYNviYeOTbH5YMJAdkibpFntr+bqk0WdvL4TQ
	 5qCtSzZp3zPrqrSfjui3hXsOSoWxwJOm2w0bnpa4CKIfy63M/E94xq8ska3rJpD/vQ
	 Ldh1moy0u4o3Q==
Message-ID: <sashiko-outbox-259476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] PCI: of: create a helper for building a ranges
 property
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Elder" <elder@riscstar.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209191511.2042230-2-elder@riscstar.com>
References: <20261209191511.2042230-1-elder@riscstar.com>
 <20261209191511.2042230-2-elder@riscstar.com>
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
Date: Wed, 09 Dec 2026 19:29:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] PCI: of: memory leak in of_pci_prop_ranges()
- [Medium] PCI: of: unlocked two-pass resource scan in
  of_pci_build_prop_ranges()
- [Low] PCI: of: wrong struct name in of_pci_build_prop_ranges() comment
--

commit 35ea207321e032afe14d3cf74f2bbeff07a855af
Author: Alex Elder <elder@kernel.org>

PCI: of: create a helper for building a ranges property

This commit moves the logic that builds the "ranges" property cell array
from of_pci_prop_ranges() into a new of_pci_build_prop_ranges() helper.

> diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
> index bc0827e73871f..b6495e41d6684 100644
> --- a/drivers/pci/of_property.c
> +++ b/drivers/pci/of_property.c

[ ... ]

> @@ -104,60 +108,96 @@ static int of_pci_prop_bus_range(struct pci_dev *pd=
ev,
>  					       ARRAY_SIZE(bus_range));
>  }
> =20
> -static int of_pci_prop_ranges(struct pci_dev *pdev, struct of_changeset =
*ocs,
> -			      struct device_node *np)
> +/*
> + * Build a "ranges" property value that defines the mapping between
> + * child and parent PCI address space for each of the given PCI
> + * device's resources.
> + *
> + * Returns a dynamically allocated array of u32 devicetree cells, or
> + * a null pointer if allocation fails. The cell array is built as a
> + * of_pci_prop_ranges structure consisting of 8 32-bit cells in host
> + * byte order. It is suitable for use as the value of a PCI device
> + * node "ranges" property passed to of_changeset_add_prop_u32_array().
> + * The total number of cells in the array is returned in *count.
> + *
> + * Caller is responsible for ensuring the returned pointer gets freed.
> + */

[Severity: Low]
This comment names of_pci_prop_ranges (the function below) as a single
structure, whereas the cell array is an array of struct
of_pci_range_entry.

[ ... ]

> +	/* First count how many resources will get a range property */
> +	res =3D pci_resource_n(pdev, first);
> +	for (i =3D 0; i < num; i++, res++)
> +		if (resource_size(res) && !of_pci_get_addr_flags(res, &flags))
> +			resource_count++;
> =20
> -	for (i =3D 0, j =3D 0; j < num; j++) {
> -		if (!resource_size(&res[j]))
> -			continue;
> +	entries =3D kzalloc_objs(*entries, resource_count);
> +	if (!entries)
> +		return NULL;
> =20
> -		if (of_pci_get_addr_flags(&res[j], &flags))
> +	ep =3D entries;
> +	res =3D pci_resource_n(pdev, first);
> +	for (i =3D 0; i < num; i++, res++) {
> +		u64 size =3D resource_size(res);
> +
> +		if (!size || of_pci_get_addr_flags(res, &flags))
>  			continue;

[ ... ]

> +		ep++;
> +	}
> +	*count =3D resource_count * sizeof(*ep) / sizeof(u32);

[Severity: Medium]
Can this two-pass scan overflow entries if a device's resources change
between passes?

During hotplug or sysfs rescan, pci_device_add() exposes
resourceN_resize before pci_bus_add_device() calls
of_pci_make_dev_node().  Since of_pci_build_prop_ranges() holds no
resource lock, a concurrent CAP_SYS_ADMIN resize can mutate BARs:

CPU0                                CPU1
pci_bus_add_device()                __resource_resize_store()
  ...                                 pci_resize_resource()
    of_pci_build_prop_ranges()          ...
                                          reset_resource()
      pass 1: skips zeroed BAR
      kzalloc_objs(..., resource_count)
                                          pci_dev_res_restore()
      pass 2: ep++ past entries  <-- slab out-of-bounds write

If resource_count was 0 in pass 1, kzalloc_objs() returns ZERO_SIZE_PTR
and pass 2 faults immediately.  In the opposite order, pass 2 populates
fewer entries than resource_count, so *count emits trailing zeroed
entries.

Allocating the fixed upper bound (num entries) in a single pass and
computing *count from (ep - entries), as of_pci_prop_ranges() did
before, avoids the race.

[ ... ]

> +static int of_pci_prop_ranges(struct pci_dev *pdev, struct of_changeset =
*ocs,
> +			      struct device_node *np)
> +{
> +	u32 *value;
> +	u32 count;
> =20
> -	ret =3D of_changeset_add_prop_u32_array(ocs, np, "ranges", (u32 *)rp,
> -					      i * sizeof(*rp) / sizeof(u32));
> -	kfree(rp);
> +	value =3D of_pci_build_prop_ranges(pdev, &count);
> +	if (!value)
> +		return -ENOMEM;
> =20
> -	return ret;
> +	return of_changeset_add_prop_u32_array(ocs, np, "ranges", value, count);
>  }

[Severity: High]
Does this leak value?

of_changeset_add_prop_u32_array() copies the array into its own
allocated buffer and does not take ownership of value, so the buffer
returned by of_pci_build_prop_ranges() is leaked on every call to
of_pci_prop_ranges().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209191511.2042=
230-1-elder@riscstar.com?part=3D1
