Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359257;
	b=FTK6Dl1+ZBClBaGH5rPT2R3/rJcrtLrEvwLdMM5r2FoNhjnFZz+uLRFvIKMvXIkQzoTO
	 SpNW3D7ebW3XzcGGDWXqcYQ9ykLA8eInogCoTzngar+bsZJ8XXysX2Jmsd3ICWtttYOE8
	 MTl8LBuKqf+kivdKBVdrIG5TAnvVnCePtLH5Aaoglp3vbf7LRRgysC81rhI5SNTPhkOtG
	 t54eivxfgZ5lcvdMm57PSC4lZurhn/kS1ssGW8KczEwYj90F6ginDbulvlHY5eSVK7VWO
	 eEU1BjhAcIsfkag0hSR1rUuzpXj3OzF+7tmO/V5I/5Q2d7fv9Ugnh43/Gvm2kHQvj1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mL5d1CvGs9D8Hhv4Yli7RSGsMBx8hN7yWskV+N8kzoE=;
	b=qS4XPS3D2eOZxrPBw4rUj6Bk//00Qd3hAr4zZvCauEDlCuu3UNm3fNkfYfd4E6kwi0Hf
	 arTWOVkbI+AJq91vg6FJTFnStJmaqpF/BZWLLTfwQnlbnKiRHCD0dYa87/L4QhyatDDir
	 c0uLHIszdhnne8fVpG/jmcAYJWAjNw/9O66q/dq+/S6kJ45XFOATgOQPoNNeEiAfl3ZX6
	 gDMkN6dzB5DpfF9uWwukVzqXbTjHymEZLm+BOer5PUQCd01PA/f0Dz05Cjrf9QYYqAeN2
	 rF6JU9JbyEg1IO9f6TBeuNJ3tJN2MIhgndrOC+BmilK1BES3zSvgyQfew6Ty1fUAzXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=WyyWptTm;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078D0606A31D
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 18:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 078D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=WyyWptTm
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-48ed188ee81so553599fac.1
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 10:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797359256; x=1797964056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mL5d1CvGs9D8Hhv4Yli7RSGsMBx8hN7yWskV+N8kzoE=;
        b=WyyWptTm43eiv4ywFwKRxUajQI7G5gEeiHGRLyoNssYC4jNLIojCJFQnbSuagO2aR2
         MSUoUoKjPM7S4I9NENHak7qk+hxNtd8bGvahRv8xXEiVzAHVsH+RpNqXLAZg0tr/c7E7
         EnIoLD7NMDpbkiRzFmimnrOQ/PIQYMbtPUPCdOplY1EERUZCfXP8iq5iJP4789h78I5d
         txdD82diwr8i99tzTjvEAH2ujKuEKqW4yoUqHspvlxmYitqcyi/edRcmdp3S6J//B4wy
         6sxFfIiDmXKwPbTa8c+yGBjlywaBxo6vZIUIAw0sfzJZKJJ4ARfbpCOjGdD2/XHKMxw6
         iQjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359256; x=1797964056;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mL5d1CvGs9D8Hhv4Yli7RSGsMBx8hN7yWskV+N8kzoE=;
        b=gyaI0n/BALAmM9hLEQEJ7+I/NPvR9OrocNuPw0viAwKHZMoDGB42uNWDz0OrTjWiz5
         +snWQiFqlyULxbOUtynhyyk7GJPdnBzrfDHBSsp574Lx49WvjodUEtqKHu3i/dliM9dc
         cKcDhOKfWuJVnSNZLi+Q0SAeUypWlxPHZLJe7I0UsC/E0yahNMgOvO/qSRF33u/pE+QP
         mVYIIJCmYMHtcM1hVSp0tqHMpzCUW+6Q2iyV3pyVl//bs0q2FqEZL0oW0q/8xGbmJp5a
         E0y46WF3rz+MkUvqzsC263XJAXBvFzpfA5MRG1wHf5frxBaXMBkD8shqpxs6uASPK556
         5JxQ==
X-Forwarded-Encrypted: i=1; AL+hErGx0vDsiyYyIuEVa/NWWu5KVWyBNwu9tPHXH6lx9HikhXo83XQ1D4lwAJLX+SGzbHyPyjFqQOqUjZo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGL4kPDYFh/iBE8/Mwl5xZXVEFmGjKFVreoZqNFE1HQtlEZCC8
	4FFj8jkx0VgxCMDOlxtWAth+o2ugJQGGNQ7NyXdZkLeN62ihWPKgEFSTC/wxjR9agAc=
X-Gm-Gg: AZFdTZdlk/10sWjLltqK2leC40Z2evu+v3486FmST3lC0Mh1HOHBlxpiTyC0On8stmv
	26GP9ifWyXVb06YxxbQMRtrzrHgIMzEn7tV8oJuF9Crg4wNHkHUZ39onmDVR3mxYDfVN9T/r73o
	vFFHaNT2x0dQ2UBvdDkP6ImDACwkX3iXSon7XISz0A10ejk0ErNkWAApxPLtoiQ3h5aUK4UbJ20
	dYhHCH3qeWE0nECKg0SxbGikp336NE5OSaI/1Hw7bPolmRF2c7bcvatNud1IJJVYM1EwAOx5R3T
	0+vFNS4K3VXMNXi9BcKRcyalGS+INfJZJlmZebihEexngz8MmyVmaQ90vMX9ly5VsVliKHmq5m8
	fQvk8wKVbgEEy+04lj72vreGGn1nqwzlKfGK7OwODMEBb2vtX5OlmKpOR3BQpxuQOuRrcPyA/to
	V9GYaSBtM/5R/vpg8QHv/8G6KmPlp+rDqfZDZQjUDfi271u72Qu3Bo3s+3fNf9qKwkrpWLSc2DK
	IUv+xLB/qxEYYkSHReK52bIKWlGxND3kTdcTv42oQ8zokOoaX0sWEauP/BATWhUMuwWbY1Rb4yp
	y6gOSsmyP3/sgLdorNIIKmPZRTX1mCbBiJ6MZWpuRcT/z+i76ZjvDNI5LH2tjGyUQnRUt46tcvk
	=
X-Received: by 2002:a05:6871:4143:b0:47c:2737:edd0 with SMTP id 586e51a60fabf-508bd783ef2mr479983fac.1.1797359255766;
        Tue, 15 Dec 2026 10:27:35 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1732csm2159065fac.6.2026.12.15.10.27.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 10:27:35 -0800 (PST)
Message-ID: <9649e9e3-62e8-4c8f-a9fb-0a9830f7bf6b@riscstar.com>
Date: Tue, 15 Dec 2026 12:27:34 -0600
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
Subject: Re: [PATCH v5 0/2] PCI: of: update endpoint ranges dynamically
From: Alex Elder <elder@riscstar.com>
To: bhelgaas@google.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org
Cc: daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, linux-pci@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209191511.2042230-1-elder@riscstar.com>
Content-Language: en-US
In-Reply-To: <20261209191511.2042230-1-elder@riscstar.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

I'm responding here so it shows up related to *this* series, but
parts of what's stated below is sort of independent of the code.
(Some of what follows comes from private conversations I've had
with Rob Herring.)


What we need for the TC9564 (which uses pci-ep-bus) is to have the
assigned PCI addresses for function BARs be accounted for, such that
the address translation specified by devicetree works correctly.
What I proposed works, but I think Rob isn't convinced it's being
done in a properly constrained way.


My conclusion is (aside from the points Rob makes) that the approach
used in the current series could work, but it would be modified so
it replaces the "ranges" property for *all* PCI function nodes
using pci-ep-bus, without attempting to preserve any existing
values.  In this case there would be no special handling for an
empty (or non-existent) "ranges" property.


I'm going to review below key points related to this issue
(in no particular order) to provide context, and I'd welcome
feedback/suggestions/discussion.


First, for devicetree address translation (for MMIO in particular)
to work, all buses up to the root must define a "ranges" property
to define the mapping between child bus address space and parent
bus address space at each level.

If a PCI function has a devicetree node, a pci-ep-bus sub-node
represents a bus, so therefore both the PCI function node and
the pci-ep-bus sub-node(s) *must* define "ranges" properties.

--> This is contrary to something proposed in this series.
     From here forward we will not accept a PCI function node
     having no "ranges" property if it has a pci-ep-bus sub-node.


Second, a devicetree node representing a PCI function with a
pci-ep-bus sub-node has a "ranges" property that has from 1 to
6 items, each of which consists of 8 cells.  Each item has:
     <child_base  parent_base  size>

The child_base field has three cells:
     <BAR_number  0x0  0x0>
The parent_base is a 3-cell PCI address:
     <PCI_flags  0xUpper32  0xLower32>
And the size is 2 cells, defining the size of the mapping
     <0xUpper32  0xLower32>

Both 3-cell addresses consist of an upper cell (BAR number
or flags) and two lower cells that define a 64-bit base
address.

The parent base address is a PCI function BAR address.  A
PCI function can have up to 6 BARs, so the "ranges" property
can have up to 6 items defining how each BAR is mapped.


Third, PCI BAR addresses are assigned at runtime during PCI
enumeration.  In general, it is impossible to know what address
will be assigned to a given function's BAR before its bus
hierarchy has been enumerated.

--> This means a DTS file defining a pci-ep-bus node *cannot*
     in general specify a correct "ranges" property in the node
     representing the PCI function that contains it.

--> Note that there are static platform configurations in which
     the BAR addresses could be deduced.


Fourth, Rob says it is not strictly necessary to preserve a
"ranges" property value that is already there.  But if we
*needed* to preserve an existing value, there's no good way
to indicate it's required.

--> It shouldn't be necessary to preserve an existing "ranges"
     property value, unless an existing devicetree defines one
     using a strange address mapping.

--> I thought it would be best to preserve what's defined
     already (and known working).  I proposed using an empty
     property ("ranges;") to signal that one should be created
     dynamically.  But this differs from the normal meaning of
     an empty "ranges" property.


Fifth, we should not allow devicetree properties to be arbitrarily
changed without having a policy that explains when and why it's OK
to do so.  (Rob made this point, and I'm trying to capture it but
I might be missing or wrong about what he's looking for.)

I suggested that the "ranges" property update could be wrapped in a
"real" devicetree overlay, which got applied when (after) a PCI
domain got enumerated.  It could then be un-done and redone if
the domain needed to be re-enumerated.  (Note that I don't know
PCI well enough to understand what would trigger such an event.)

Rob says there should be a policy, for example, which indicates
where in a devicetree an overlay can be applied.  There should
also be a way to know *when* an overlay should be applied.  And
the kernel should enforce these restrictions.


Rob mentioned three more things.

First, there is an expectation that (most of?) a devicetree
won't ever change.  The kernel might have already read/used
something (*anything*) from a devicetree, and if what was
read *changes*, there is no way to go back and fix things
up to reflect the change.

Second, he suggested that it might be possible to have a given
PCI function *require* being assigned specific BAR addresses.
The DTS file would specify such an address, and the host would
be required to use it.  This might be similar to Open Firmware
doing PCI enumeration and programming BARs.

Another suggestion was that a devicetree overlay could be used
for each BAR (or perhaps each pci-ep-bus?).  Then the BAR
addresses (and "ranges" property value) could be defined/updated
at the time the overlay is applied.


I'd really like to get this series merged, but not if doing
so introduces future problems.  Does this issue suggest future
changes to improve how updates to a devicetree can be supported?

					-Alex
