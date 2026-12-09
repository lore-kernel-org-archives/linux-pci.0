Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857293;
	b=ghuhYSDhuOwR5zNEFHWwWzUzoDe+B7QnjHZkZSHQZIC90ziAH7u0fzGyCkaHWHN7wDKV
	 Jxj9m8AUUDPlXMHS0A4Xg5kV+zNfPa3I0dqzX/deounaJSnMwwGiY3dSCGWIyeF7ayadi
	 IYFULKDtTJV8a7IS7yikt90CNUI2xNfVqLza1h2/ThFOIL1ys25sFK403Z+hUQDlXhU1V
	 ALYQLmiiwPYHF5RGNDNyiEuyHU7SlepWoUatVMWeMEBK21XVoOp2372z5jimIJn+x5UK0
	 Euq+HjSeSiq+eLI48L5O6Wh3NP+mAnHzkmptX+TmzWyZktWFv8IkuGkai3TZT1v04Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RzQ0+3SztDYWYttk4zLUNffsp8CXZ9MspVIujBNjshk=;
	b=Fywg807LkEZhl/pfFNfmlm3ZC/Wxeow7s4Nihu9f4ZhaxBs9gALofDxbKXWfUy6aNLr5
	 27LEL+kFLvDQ9SuNkHVdoyh1r2VH9OiSEl9Fu6msJ4gu9hJtEQAioA+hr/7JMp/1DT+qK
	 082DKaPPwNM5zD8S6FKAQF95OeSHxvcT0ILb6H+vxJxAF/o+vD/GsN5Rn4icv2g5J72Xd
	 DaJbXNpI6OCUpY+1ACi2q0KFGq31Z4cv8kqvPMewgBP0+17bCHONrCOwopD/Qz+3MRRrz
	 kikO//dIjW83+L4XWMh7as0gmX8W2IpFNsl1AGYWFpSScmbeUJ3XcQoJUKE09TmMuDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=jHgaMcfo;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4674A606A31A
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 23:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4674A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=jHgaMcfo
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-483d290f398so688198fac.2
        for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 15:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796857291; x=1797462091; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RzQ0+3SztDYWYttk4zLUNffsp8CXZ9MspVIujBNjshk=;
        b=jHgaMcfoOp5vhX5s0xTO/gLBSsM4xZCjGuVM5W1kJdheXWyauhIZ9WMA0Wqh2gm7bx
         Yn2YRaXNkl/AxLbHlQVh8M/O2n87vDNk7rA80zHStW4L0VaEcmCfmgszCJgzW8tHgqNT
         IZLUPzH/1cW2jSVebfV2Op/kn+mU4ijZhpPHDwr/7opVkc4OukOq+dkkzyLIqoh5pGSk
         G0JywmdwjOKspFOx2H5i5Pv5K0pIf4jpJpsAdbVUgmBmcr0mnQw8HxmVD1aUL7u15pXM
         3wNxaPIprTSc7zwdTXC9YMLvpudrbBOPChmbjra8iQbhI3zqMCq6rPV7aL8dWhlJ4up2
         yXVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857291; x=1797462091;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RzQ0+3SztDYWYttk4zLUNffsp8CXZ9MspVIujBNjshk=;
        b=ybEMGyhAB0a3HtmHQQifHsuzKsg3iZeTQvf3cOh8mvzw5vU7b68kgKv2TpWpjo3NEn
         Dx5CjnH1Gggyj0cfra2S0CmjANpbPM0zqH3lUc+l3EmbUfMxD/oDBZwhpy3vz2se9N25
         Uuc16JZT59Yt2UU4OjLsjN1G7l/beyXnzpxCDYgexfEfa3RuCPg/Awy7OvRNs+MwIr5t
         I+0qHt9NvJr5uWVyko+BiPzXSUNDgmsS2WPBMKW+ZZrcdcn808ESNYYr3bMqzgJ9xr2u
         96qCw9HWnMTJ48IvFJKk3GM4oXYR29yaIj+wND8GNTdJNXrLL9G55vEuj80BLM0fj4Xe
         avoQ==
X-Gm-Message-State: AB4q+uHo5eoeNXlKFEuaSXyInSwUIAo/8gl0K19hS8wxl+9UXxODkSpq
	EVe9tlwfZFNQGzZrxGbjCmZ6vj4ynD4G5zGZ58RiyrSjK+Yr9sbZ0aOK2A2qcO42KH4=
X-Gm-Gg: AZFdTZc0mrczBLTeoMyR/5BQto/Lh5WzY0Lh32zWf3PCD/oE33Z9L2iQcqwsRzCYNEp
	HqDWfEyoN6sra2UGRhHifm8qBeMKK/NLfHKJwKacX7xFTe6088UGNo3u8jqUh50Okw8OyOatT0k
	Y4uW7gkNYnTvjshjRwTJ+80naPnTXzicjlY+W64mynhqnTgc8X647dZl5ReFfI2QDJ/+EMO+ScH
	lOhrsWVhCc4jPGNIM1DNsUrdfuTNerjp9p1nyl8cCgSu86TtQU/TIRbJDf8w3iRnnPRxAjU2dGJ
	WW76V2g9JYrsdU2Ka3ibrqYc2UZgIfGO9Yy+tSATjmbOEi5Mh7Z9DAD+QcauKZkmmKQuoMCE9QX
	VP3vEkuY0mh19RTKR/R7HAuZYrRAFsFFxxNA86iY+5Rd1HBnF2a2IlQzkhP8x+nPL0AbuCas6iC
	xkZm/KhAQDWhTjD53d7YzTmbvT94cc+MUVFUk+Y//w4C8C5qWv67y8wwLZmiRjO1HGIFDo8Iwrl
	g6imZfHc5QnfDeaZvntLIvWMLRIhaG6XVTu2OETLz8NMMckCBfsDLndY63HNUhcA3MSpAkzpN2Y
	9zv0c/hOZn+3mWfG8PeGUDdOEo+SmZR6S8cTFLM62gAFvCHPWkd5
X-Received: by 2002:a05:6870:5250:b0:4a7:6dc:af5f with SMTP id 586e51a60fabf-4f5156438e8mr3432164fac.53.1796857291053;
        Wed, 09 Dec 2026 15:01:31 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c0f3398fsm3091694fac.10.2026.12.09.15.01.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:01:30 -0800 (PST)
Message-ID: <265f3dae-1dfd-42cc-8036-e4bffe419cb0@riscstar.com>
Date: Wed, 9 Dec 2026 17:01:29 -0600
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/2] PCI: of: create a helper for building a ranges
 property
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261209191511.2042230-1-elder@riscstar.com>
 <20261209191511.2042230-2-elder@riscstar.com>
 <sashiko-outbox-259476@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-259476@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 1:29 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] PCI: of: memory leak in of_pci_prop_ranges()
> - [Medium] PCI: of: unlocked two-pass resource scan in
>    of_pci_build_prop_ranges()
> - [Low] PCI: of: wrong struct name in of_pci_build_prop_ranges() comment
> --
> 
> commit 35ea207321e032afe14d3cf74f2bbeff07a855af
> Author: Alex Elder <elder@kernel.org>
> 
> PCI: of: create a helper for building a ranges property
> 
> This commit moves the logic that builds the "ranges" property cell array
> from of_pci_prop_ranges() into a new of_pci_build_prop_ranges() helper.
> 
>> diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
>> index bc0827e73871f..b6495e41d6684 100644of_pci_make_dev_node
>> --- a/drivers/pci/of_property.c
>> +++ b/drivers/pci/of_property.c
> 
> [ ... ]
> 
>> @@ -104,60 +108,96 @@ static int of_pci_prop_bus_range(struct pci_dev *pdev,
>>   					       ARRAY_SIZE(bus_range));
>>   }
>>   
>> -static int of_pci_prop_ranges(struct pci_dev *pdev, struct of_changeset *ocs,
>> -			      struct device_node *np)
>> +/*
>> + * Build a "ranges" property value that defines the mapping between
>> + * child and parent PCI address space for each of the given PCI
>> + * device's resources.
>> + *
>> + * Returns a dynamically allocated array of u32 devicetree cells, or
>> + * a null pointer if allocation fails. The cell array is built as a
>> + * of_pci_prop_ranges structure consisting of 8 32-bit cells in host
>> + * byte order. It is suitable for use as the value of a PCI device
>> + * node "ranges" property passed to of_changeset_add_prop_u32_array().
>> + * The total number of cells in the array is returned in *count.
>> + *
>> + * Caller is responsible for ensuring the returned pointer gets freed.
>> + */
> 
> [Severity: Low]
> This comment names of_pci_prop_ranges (the function below) as a single
> structure, whereas the cell array is an array of struct
> of_pci_range_entry.

I'll reword the comment to talk about "of_pci_range_entry"
rather than "of_pci_prop_ranges".

> [ ... ]
> 
>> +	/* First count how many resources will get a range property */
>> +	res = pci_resource_n(pdev, first);
>> +	for (i = 0; i < num; i++, res++)
>> +		if (resource_size(res) && !of_pci_get_addr_flags(res, &flags))
>> +			resource_count++;
>>   
>> -	for (i = 0, j = 0; j < num; j++) {
>> -		if (!resource_size(&res[j]))
>> -			continue;
>> +	entries = kzalloc_objs(*entries, resource_count);
>> +	if (!entries)
>> +		return NULL;
>>   
>> -		if (of_pci_get_addr_flags(&res[j], &flags))
>> +	ep = entries;
>> +	res = pci_resource_n(pdev, first);
>> +	for (i = 0; i < num; i++, res++) {
>> +		u64 size = resource_size(res);
>> +
>> +		if (!size || of_pci_get_addr_flags(res, &flags))
>>   			continue;
> 
> [ ... ]
> 
>> +		ep++;
>> +	}
>> +	*count = resource_count * sizeof(*ep) / sizeof(u32);
> 
> [Severity: Medium]
> Can this two-pass scan overflow entries if a device's resources change
> between passes?

If the device's resources change between passes, I suppose
it could.

The suggested fix is simple though--just allocate an array of
the maximum number of entries (held in num, which is either
4 or 6) and only use the ones needed.  So that's what I'll do.

> During hotplug or sysfs rescan, pci_device_add() exposes
> resourceN_resize before pci_bus_add_device() calls
> of_pci_make_dev_node().  Since of_pci_build_prop_ranges() holds no
> resource lock, a concurrent CAP_SYS_ADMIN resize can mutate BARs:
> 
> CPU0                                CPU1
> pci_bus_add_device()                __resource_resize_store()
>    ...                                 pci_resize_resource()
>      of_pci_build_prop_ranges()          ...
>                                            reset_resource()
>        pass 1: skips zeroed BAR
>        kzalloc_objs(..., resource_count)
>                                            pci_dev_res_restore()
>        pass 2: ep++ past entries  <-- slab out-of-bounds write
> 
> If resource_count was 0 in pass 1, kzalloc_objs() returns ZERO_SIZE_PTR
> and pass 2 faults immediately.  In the opposite order, pass 2 populates
> fewer entries than resource_count, so *count emits trailing zeroed
> entries.
> 
> Allocating the fixed upper bound (num entries) in a single pass and
> computing *count from (ep - entries), as of_pci_prop_ranges() did
> before, avoids the race.
> 
> [ ... ]
> 
>> +static int of_pci_prop_ranges(struct pci_dev *pdev, struct of_changeset *ocs,
>> +			      struct device_node *np)
>> +{
>> +	u32 *value;
>> +	u32 count;
>>   
>> -	ret = of_changeset_add_prop_u32_array(ocs, np, "ranges", (u32 *)rp,
>> -					      i * sizeof(*rp) / sizeof(u32));
>> -	kfree(rp);
>> +	value = of_pci_build_prop_ranges(pdev, &count);
>> +	if (!value)
>> +		return -ENOMEM;
>>   
>> -	return ret;
>> +	return of_changeset_add_prop_u32_array(ocs, np, "ranges", value, count);
>>   }
> 
> [Severity: High]
> Does this leak value?
> 
> of_changeset_add_prop_u32_array() copies the array into its own
> allocated buffer and does not take ownership of value, so the buffer
> returned by of_pci_build_prop_ranges() is leaked on every call to
> of_pci_prop_ranges().

Yes, this is a leak here.

There are (or will be) two callers of of_pci_build_prop_ranges().

The first is in this patch, and yes, this is a leak; previously
the allocated array of of_pci_range_entry structures was freed
after the call to of_changeset_add_prop_u32_array().

I will fix this spot so it does that, as before.

The second caller is of_pci_update_endpoint_node_ranges(),
introduced in the next patch.

There, the value returned from of_pci_build_prop_ranges() is
assigned to a property structure's value field, and then
the property is passed to of_update_property(), which
consumes the property (including whatever its name and
value point to).

So this second caller does *not* represent a leak.

So the fix is to *only* free the allocated value in
the spot pointed out by Sashiko, but to not do so
in of_pci_build_prop_ranges().

This is what I will do.

					-Alex
