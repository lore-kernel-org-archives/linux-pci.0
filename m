Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346182;
	b=SNwOC7qI1R1z2lJbju5xnBdC3uOm+hgWksBdTChAhu3w6QsX889cViIRWq8O+Yflkeo4
	 yN3iteoNENTKS8iovgaXTE+DGzGu0fGOVgyLYcOUEpTIunY0+osRWX8aH9TGhruEFB5N3
	 bcld9hMiB6bF8TdbexAgCgKaNvDPUtVvhFoLiFvjMP4QhjlwXuGT9HaqNC8e4MJXvEP2u
	 6+XOzt3zsLdCJbf2DqIO6DcmoNcDcU9lzDogYHiJeAc83xVUi7VJRwFMYkfrmPNmK2h9W
	 So5Lp5gpy20RwXcDjiGgvZ7fJTkDviIQJfDRouN/7f2e+P2aD63+TIugwu/c+DqtHFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=e+AN8f3GgrAZw37SoKf45XDhP8SDQcw61UvNKc+hBZE=;
	b=QlmyE/Ux0uQpS0LfNllD7h+uMdx836Rt6Y//U7G6ZrVKs+6wktsymTA2ZvN8pUx9OC/B
	 PXHSpE28X/QqdR51YSOMZmpj3DcVh60lUPl01moeF5IrezZLQFHeX+oKLbNja4yx6RfY9
	 KsfNFq154dbvVx3TiIT2957my4fyFGCo7AV5lO7dTiNz1qaY/cQk3j6YO1hvF/oPVH0C8
	 MUhtiwZ4fMIfFh6PAjT/W553rITp8Vd0/goCsFgqLijCb2WzhIT50qwa+pml42m7TB3WB
	 ILbSyEf+GnCp2b0uu7UZVrl6mkr/mwBlMzEQbGbFh294XWjOC0Vd/G5X1hY5wqHlwJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=PeGCSYsC;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C870606A31F
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 14:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C870606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=PeGCSYsC
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57e468d51b1so320608b6e.3
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 06:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797346181; x=1797950981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e+AN8f3GgrAZw37SoKf45XDhP8SDQcw61UvNKc+hBZE=;
        b=PeGCSYsCwT4F3W1X1L5LUhV6w4WI/F3seA/V7JFDC2hOHMYX8ztHUpmQt0ZeBSX5Gr
         MWu09If/x7hg5WacRb/U2XpEZcaoYY0owJlqFx7e9tuLYGNvtw4PqXMAZ/t4PyTE3cvc
         158rPP8/2JAMJes4xp0tGrhYYnNuzuBYm8tjsAaPb/DeSqoWe+RKdWdklCWuGicmdaMg
         PgCpOcKBEt2WxpmhXIQJGNzpl4mrSh/JzoYSsyDOMHBU5bZ6fNfTCdshemxNPOdQ2J8m
         CDqW26AOJ9N/1vRlPX8JX4qTn0pMGXSdq8ZMAbncBvyFXLz7B+36UEDHUCMz7fVBtJtU
         2bFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346181; x=1797950981;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e+AN8f3GgrAZw37SoKf45XDhP8SDQcw61UvNKc+hBZE=;
        b=Z0pFFWI/RNoOHVbX+lZVbMW5h6IvCVdx1lC93FgHNejo+T7udPejFTvGERNISMQi+y
         qK8+I10Mm3uqgNU7DuhqqXip902VcYBdaBr5/3jrFrnJ1KcX865LuQe+1AnZkVlWrxTH
         c5Yga/IDYc2Ulnb7Lm3VYJf/uflQQEa6K8NwEAbiCrrSwcucbux37804ps5jrYAs260T
         f3pxJ+ui+u3CHQicwa498Eh2gmoirCrnWjjjt6f2nlLR2JIZNKWu4CNSQP0ROqgVMzPX
         lpHVuZcaXTeYFoYWouSkUJGg8Z3MVvv2JMWN3o7jvpezxB4K65u+E9apcQB06Lrt+Ptz
         6JOQ==
X-Forwarded-Encrypted: i=1; AL+hErEJfRFQBqz78vY/SQQrHo9sjtpyEAVpxSFpxLulwE2ZMx/bfetjV+fxShZnyAZ51obvTXcMjA4Pzsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7GfMztYU8b/FbwlUhxl/CV9u/9bni5958ahLD6KfLXs4PK4wJ
	t4bYIARudWB393IiCtwyYJ5ILX5peeTTcT0df4kbuUSOqRTNb69StTXNDZNw5EtNzE4=
X-Gm-Gg: AZFdTZfy2+GK/DPzj3n3MQwyamn8AqiSy//jhpPMwpl+h7fPgbarnX3xAobqMA3Rkq8
	hep3VoFHCxdwTLMGPsJyEb5diZ5Vj4+f8JblRDZZbMx33zNMoiPeLNCTn4vtacKdfREyBxVmtdA
	Y0+5zYVIxhWjz09Ly+yLR9URVlBxM8ulFhBNKS9dcc3FUeQq5TIzWlmhqNfc9/I20p+edhFKINB
	eJH3AI3A41YrriqeBzQkD8xBimmkAHxs0XPwy6sXYr4h4JZCD0Vyk5C8xrIphV3q0TMwtrXwSul
	b55Hp3Lr7YQIGz/m0J5mgvlLTbMT28XMptwXwuoFv68TFm1cjgnbec9aj2GBpBsAnJLXZSWFGRZ
	BPb0IE58yWN0oL76KEUXg3fsaqkQGRkQpuKEM6tVZCPtas1KoUvAcJA9ige0kIc9xw3uxiFZ0/9
	BaIiuqw9zkQzvgzb6Wx3XHUuFy0cE/KsCzZPe8WI+tyqbA0by3spPkuuxAuucG422zUF0JIs94y
	LJiwPyxIjH8nlgUp9zoWAVHYBwf0wbw6LMh3QXA+Z5cvXqE2oNbKPUhgXxuFb4pJrhThnRjtrvr
	aC/Okuc1nSrzeryeotBRfBCKtlXIJP5DoSaArRvRpfI0P0qwHuriIw==
X-Received: by 2002:a05:6808:c3c8:b0:4f4:b5ba:a241 with SMTP id 5614622812f47-57fedc6e53emr10188200b6e.39.1797346181053;
        Tue, 15 Dec 2026 06:49:41 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043d4c39bsm1368712b6e.9.2026.12.15.06.49.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:49:40 -0800 (PST)
Message-ID: <c326408f-3e88-4824-952b-7b8e3e0a460a@riscstar.com>
Date: Tue, 15 Dec 2026 08:49:39 -0600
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

On 12/9/26 1:15 PM, Alex Elder wrote:
> This series fixes a bug in PCI devicetree handling code.
> 
> If a PCI endpoint function is represented in devicetree, and it
> implements a PCI endpoint bus, its ranges property must be created
> dynamically.  This is because the PCI function's BAR addresses are
> assigned during PCI enumeration, and a static ranges property cannot
> assume a particular static BAR address matches what was assigned.
> 
> The solution is to dynamically generate a ranges property for PCI
> functions defined in devicetree that implement a PCI endpoint bus.
> 
> 					-Alex

There was some discussion on version 4 that affects how this
series should be resolved.  I'm going to summarize the status
here.  I'll then mention the comments from Sashiko on v5 that
I intend to address.

There remain some fundamental issues about when/whether/how
the ranges property can or even should be updated dynamically.
I'm going to discuss that in a separate message.


First, the discussion from v4:

Documentation of the 3-cell "BAR address" format (patch 1)
- Mani felt that the format of "BAR addresses" (in particular, the
   encoding of the first cell as the BAR number) wasn't adequately
   documented.  He suggested updating the documentation for the
   ranges property in "pci-ep-bus.yaml".  (He later said he didn't
   feel strongly about doing this.)
- Rob pointed out that "pci-ep-bus.yaml" defines the format with
   the constraints already:
     - the endpoint specifies #address-cells 3, #size-cells 2
     - the endpoint specifies one or more pci-ep-bus properties
       compatible with "simple-bus"
     - the endpoint must have a ranges property
     - the ranges property value must have 1-6 items
     - each item has up to 8 cells
     - the BAR number is the first cell in the first item
     - the second and third cells in the first item are 0x0
- I agreed with Mani that the first field of a PCI address was
   better documented than the first field of a BAR address (and I
   I got a little confused about it initially).  But I proposed we
   defer working on changing any documentation about this, and I
   agreed to take responsibility for that.
     - Rob and Mani both agreed to that.
- I thought the address portion (second two cells) of the BAR
   address didn't need to always be 0x0.  Rob thought that could be
   true but it's best to leave it constrained at 64-bit 0x0 for now,
   and that's fine with me.

When the ranges update should be applied (patch 2)
- Bjorn asked about whether the ranges property should be updated
   within pci_assigned_unassigned_resources(), or in cases like
   ReBAR (Resizable BAR).
- I explained that I could make such changes, but that I don't
   know enough about whem pci_assigned_unassigned_resources()
   was used on a PCI device, and I was not familiar with ReBAR.
   The fix I created responded to a problem that I could test
   on hardware at my disposal.  It also reuses code that creates
   the ranges property for a "fully dynamic" PCI devicetree node.
- Mani answered that pci_assign_unassigned_resources() is not
   used on devicetree platforms (like the hardware this series
   targets).  In this case, once assigned, these BAR addresses
   are not updated dynamically without ReBAR.  But the target
   system in this case does not support ReBAR (and he suspects
   none of the devices using pci-ep-bus do).  Therefore Mani
   does not believe the questions Bjorn pointed out need to
   be addressed--not until we have hardware that needs it.
   Bjorn agreed with this.

Subject lines
- Bjorn wanted the subject lines in the patches to say more than
   "introduce X" without saying the purpose of X.  This was done
   in version 5 of the series.


Second, version 5 of this series was posted but got no comments
from humans.  Sashiko identified some issues and I plan to address
them in version 6:
- A memory leak in the new version of of_pci_prop_ranges()
- Assigning a static name rather than a dynamically allocated one
   to the name field of a property structure.
- A simple fix to preclude being affected if a PCI device's
   resources change between two consecutive scans through them
   (something I didn't realize could happen)
- A misstatement in a comment

I have a new version of this series that I'm ready to send, but
before doing so I'm going to send another separate message that
talks about some fundamental issues surrounding dynamically
updating the ranges property in the devicetree.

					-Alex

> 
> Version 4 is available here:
>    https://lore.kernel.org/all/20261105212412.591931-1-elder@riscstar.com/
> 
> Between version 4 and version 5:
> - Updated the subject lines for both patches
> - Reworded the second patch description.  It's still a bit long, but
>    it's much more direct in explaining its purpose.
> - Added Tested-by tag from Alexander Stein.
> - Added Reviewed-by tag from Mani.
> - Only one space (rather than two) follows a period in the source code
>    and patch header.
>    
> Version 3 is available here:
>    https://lore.kernel.org/lkml/20260924222444.1351466-1-elder@riscstar.com/
> 
> Between version 3 and version 4:
> - Dramatically simplified the description in this cover letter.  See
>    earlier versions for a more lengthy explanation.
> - Dropped the first patch, which allowed a null pointer for the flags
>    argument to of_pci_get_addr_flags().  This wasn't really necessary
>    and didn't really add value.
> - Indicated clearly that Andrea della Porta has tested this series on
>    the Raspberry Pi 5, which uses PCI endpoint bus for its RP1 chip.
>    The current statically-defined ranges property works for this system,
>    and when the necessary PCI quirk is enabled, the dynamically generated
>    ranges property works correctly as well.
> 
> Between version 2 and version 3:
> - The ranges property for a PCI endpoint with an existing devicetree node
>    is only updated if its ranges property has an empty value (i.e., it is
>    "ranges;", or is not defined)
> 
> Version 2 is available here:
>    https://lore.kernel.org/lkml/20260910021919.3421449-1-elder@riscstar.com/
> 
> Between version 1 and version 2:
> - Included the first patch (which was previously posted in a different
>    series)
> - Modified the last patch so the ranges property is updated only for
>    PCI endpoints having at least one "pci-ep-bus" node
> - Rebased on v7.3-rc2 (and the prerequisite series)
> 
> Version 1 is available here:
>    https://lore.kernel.org/lkml/20260813220717.1394644-1-elder@riscstar.com/
> 
> Alex Elder (2):
>    PCI: of: create a helper for building a ranges property
>    PCI: of: update PCI function ranges dynamically
> 
>   drivers/pci/of.c          |  97 ++++++++++++++++++++++++++---
>   drivers/pci/of_property.c | 126 +++++++++++++++++++++++++-------------
>   drivers/pci/pci.h         |   1 +
>   3 files changed, 173 insertions(+), 51 deletions(-)
> 
> 
> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653

