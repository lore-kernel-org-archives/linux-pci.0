Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706269;
	b=r9VcykSMN5fs1/ndt35LX/D1MSLM4uulOco9yYslqrXW7bowIS1azIklUI4mDdRwtCsl
	 wOVDGXMZPLTBEBBvLFU2Ada0zyrkfzuVoG3TxuHZ/72n8Hmoma4JjsmhKkxM+e4ovGQdU
	 oz6Dc7KQDz4DdgkiYUg5OG4uBPqKIhHeQSwubyNUYsb2HOMFs8fmEIQaroMkNB4cgUmjt
	 UroqQ0po3Wie4NKr/zr1zpKK3lVb4DJACHp9d9QqRzT26qn+b7CokDXTJcJOzD+C7qYSz
	 4ZZp+cenfza4MetsoPhxjX/WsEvOYFBTyoWTtaG/+z1oGJ94tNa+UOwcVa6Bq3xA4GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706269;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=a2aQktGspIuK40LFrCjIayeMNtK8MfRGVVo4aaFJ48A=;
	b=UxQ4oQv2lqizooWsEKMiyuk24vNDamrD+6kqiazEmtbVcA4l/qvEapDIwC1hVQ1Xzx7h
	 tLDwO6Tu0mm2VlHydBLvqhdWUP8UXUheFQxujrIwCENuATO3+gaH0HUQs19kMlHmwaMQH
	 IWb+NLU/w6GcniZHd5ROsSClshnryzdTbpcydRdtapsBO9TsiixNQOy8OsT0V/oVxv107
	 bMY8W+OKelPwU6AxVGmgEihCL602RwKJwXTDNqKC+MJ/DlVjZ9D26MFzYhN6wDvne2TRY
	 yFgSf5Ss9j+fLEfb6pA/wGstOjUjMv2htKeou8IEXtpzIBV0TrRf+EQmD6b5fhvOOTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgeIgpgd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE72606A330;
	Tue,  8 Dec 2026 05:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgeIgpgd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2177D1F00936;
	Tue,  8 Dec 2026 05:04:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796706268;
	bh=a2aQktGspIuK40LFrCjIayeMNtK8MfRGVVo4aaFJ48A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CgeIgpgdfuV5fMePMZzBvzbFtRctGkzGSCcpikPnonzZL/ScJbgtkf9bZ0Gi0xk9R
	 hwbffNRf/VNmGNLTPXIfoXbBwu5P1X802cbdg3RFW3osUR6x4Fq2kCv8yis41O0Hyr
	 AT93VaESt2WIDPt1M00/3IglwQDtUtuoHW5JAUmO+j1MvVboO/UIqoy/V5KZjbsQWC
	 GZyZYHPADsgKb3RD/BAHwTENWeuqEw8mZp4SqgS7wDxy+pWdkR0qkwVWytNJeu393n
	 0gPtLtH74V5LbK1UrokdobxjAdFqpfB4uRKWOyQj9BPW1AZTCQerdTauQMNzPVavPe
	 TPrx3it46p4bg==
Date: Tue, 8 Dec 2026 10:34:18 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Rob Herring <robh@kernel.org>
Cc: Alex Elder <elder@riscstar.com>, bhelgaas@google.com, robh@google.com, 
	krzk+dt@kernel.org, conor+dt@kernel.org, daniel@riscstar.com, 
	mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com, linux-pci@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Andrea della Porta <andrea.porta@suse.com>
Subject: Re: [PATCH v4 1/2] PCI: of: introduce of_pci_build_prop_ranges()
Message-ID: <axeNsj2UpTgSCjji@debian>
References: <20261105212412.591931-1-elder@riscstar.com>
 <20261105212412.591931-2-elder@riscstar.com>
 <179665171109.82809.12982423677725704055.b4-reply@b4>
 <b41ae534-a4d7-4b49-90ce-19a5f23f697f@riscstar.com>
 <CAL_JsqKXYDCDQpYu-uimOHpXhdprwW80fEQrU4gUjeS+tnMDpA@mail.gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAL_JsqKXYDCDQpYu-uimOHpXhdprwW80fEQrU4gUjeS+tnMDpA@mail.gmail.com>

On Mon, Dec 07, 2026 at 04:19:04PM -0600, Rob Herring wrote:
> On Mon, Dec 7, 2026 at 2:57 PM Alex Elder <elder@riscstar.com> wrote:
> >
> > On 12/7/26 7:55 AM, Manivannan Sadhasivam wrote:
> > > On 2026-11-05 15:24 -0600, Alex Elder wrote:
> > >> Move the bulk of what happens inside of_pci_prop_ranges() into
> > >> a helper function that builds up the value to be passed to
> > >> of_changeset_add_prop_u32_array().
> > >>
> > >> This helper will be used in the next commit to build the ranges
> > >> property for a statically-defined PCI endpoint devicetree node
> > >> when it has a "pci-ep-bus" sub-node.
> > >>
> > >> Tested-by: Andrea della Porta <andrea.porta@suse.com>
> > >> Signed-off-by: Alex Elder <elder@riscstar.com>
> > >> ---
> > >>   drivers/pci/of_property.c | 126 +++++++++++++++++++++++++-------------
> > >>   1 file changed, 83 insertions(+), 43 deletions(-)
> > >>
> > >> diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
> > >> index 702675672fbc5..b202f45b3660b 100644
> > >> --- a/drivers/pci/of_property.c
> > >> +++ b/drivers/pci/of_property.c
> > >> @@ -8,6 +8,10 @@
> > >>   #include <linux/of_irq.h>
> > >>   #include <linux/bitfield.h>
> > >>   #include <linux/bits.h>
> > >> +#include <linux/ioport.h>
> > >> +#include <linux/slab.h>
> > >> +#include <linux/wordpart.h>
> > >> +
> > >>   #include "pci.h"
> > >>
> > >>   #define OF_PCI_ADDRESS_CELLS               3
> > >> @@ -104,60 +108,96 @@ static int of_pci_prop_bus_range(struct pci_dev *pdev,
> > >>                                             ARRAY_SIZE(bus_range));
> > >>   }
> > >>
> > >> -static int of_pci_prop_ranges(struct pci_dev *pdev, struct of_changeset *ocs,
> > >> -                          struct device_node *np)
> > >> +/*
> > >> + * Build a "ranges" property value that defines the mapping between
> > >> + * child and parent PCI address space for each of the given PCI
> > >> + * device's resources.
> > >> + *
> > >> + * Returns a dynamically allocated array of u32 devicetree cells, or
> > >> + * a null pointer if allocation fails.  The cell array is built as a
> > >> + * of_pci_prop_ranges structure consisting of 8 32-bit cells in host
> > >> + * byte order.  It is suitable for use as the value of a PCI device
> > >> + * node "ranges" property passed to of_changeset_add_prop_u32_array().
> > >> + * The total number of cells in the array is returned in *count.
> > >> + *
> > >> + * Caller is responsible for ensuring the returned pointer gets freed.
> > >> + */
> > >> +static u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
> > >>   {
> > >> -    struct of_pci_range_entry *rp;
> > >> +    bool bridge_device = pci_is_bridge(pdev);
> > >> +    struct of_pci_range_entry *entries;
> > >> +    struct of_pci_range_entry *ep;
> > >> +    u32 resource_count = 0;
> > >>      struct resource *res;
> > >> -    int i, j, ret;
> > >>      u32 flags, num;
> > >> -    u64 val64;
> > >> +    u32 first;
> > >> +    u32 i;
> > >>
> > >> -    if (pci_is_bridge(pdev)) {
> > >> +    if (bridge_device) {
> > >> +            first = PCI_BRIDGE_RESOURCES;
> > >>              num = PCI_BRIDGE_RESOURCE_NUM;
> > >> -            res = &pdev->resource[PCI_BRIDGE_RESOURCES];
> > >>      } else {
> > >> +            first = PCI_STD_RESOURCES;
> > >>              num = PCI_STD_NUM_BARS;
> > >> -            res = &pdev->resource[PCI_STD_RESOURCES];
> > >>      }
> > >>
> > >> -    rp = kzalloc_objs(*rp, num);
> > >> -    if (!rp)
> > >> +    /* First count how many resources will get a range property */
> > >> +    res = pci_resource_n(pdev, first);
> > >> +    for (i = 0; i < num; i++, res++)
> > >> +            if (resource_size(res) && !of_pci_get_addr_flags(res, &flags))
> > >> +                    resource_count++;
> > >> +
> > >> +    entries = kzalloc_objs(*entries, resource_count);
> > >> +    if (!entries)
> > >> +            return NULL;
> > >> +
> > >> +    ep = entries;
> > >> +    res = pci_resource_n(pdev, first);
> > >> +    for (i = 0; i < num; i++, res++) {
> > >> +            u64 size = resource_size(res);
> > >> +
> > >> +            if (!size || of_pci_get_addr_flags(res, &flags))
> > >> +                    continue;
> > >> +
> > >> +            /* Record the size in the range entry */
> > >> +            ep->size[0] = upper_32_bits(size);
> > >> +            ep->size[1] = lower_32_bits(size);
> > >> +
> > >> +            /* Record the parent bus address from the resource */
> > >> +            of_pci_set_address(pdev, ep->parent_addr,
> > >> +                               pci_bus_address(pdev, first + i),
> > >> +                               flags, false);
> > >> +
> > >> +            /*
> > >> +             * For a bridge device, the child address matches the
> > >> +             * parent address (including its flags cell).  For an
> > >> +             * endpoint device, the (flags) cell contains the BAR
> > >> +             * number, and the two address cells are zero.
> > >> +             */
> > >
> > > The encoding of the 'ranges' property for an Endpoint node is not properly
> > > documented anywhere. Even in the pci-ep-bus.yaml binding, only the constraints
> > > of the property is documented, but not the actual encoding. So the driver is the
> > > only place where this property gets a proper definition, which is wrong. This is
> > > present even before this series, but since this series touches the same code and
> > > tries to extend it, it is the high time the property gets a proper
> > > documentation.
> >
> > I agree with you.  The 3-cell "BAR addresses" are clearly different
> > from 3-cell PCI addresses, and I think it might have been helpful
> > to have had that better documented before I began.
> >
> > So I will take a shot at documenting this address type (and
> > the use of a PCI function's BAR number in its first cell) in
> > "pci-ep-bus.yaml".
> >
> > Is there anywhere else you think it should go?  I haven't really
> > reviewed this code for a month or so, but if it seems like the
> > code is lacking a good description of the format I'll try to
> > improve that as well.
> >
> > > Please update the 'ranges' property definition in pci-ep-bus.yaml to properly
> > > define the encoding. Especially, how cell 0 should be defined and cells 1/2
> > > should be zero.
> >
> > I'm not sure the last two of three cells is required to be 0x0.
> > It makes sense to do that, but it seems to me *someone* might
> > have a reason to use a different BAR-relative offset.
> >
> > (Maybe I'm missing something though--please correct me if that's
> > wrong.)
> 
> I suppose we could also have more than 1 region defined within 1 BAR.
> I would tend to define that it is 0s though and we can relax it if
> someone needs that.
> 
> But wait! We do document that the cells are 0 already:
> 
>   ranges:
>     minItems: 1
>     maxItems: 6
>     items:
>       maxItems: 8
>       additionalItems: true
>       items:
>         - maximum: 5  # The BAR number
>         - const: 0
>         - const: 0
> 
> The schema defines the encoding constraints which is better than any
> freeform text. So what is the ask here?
> 

Maybe it is just me. Before reviewing this series, I went through the PCI Bus
Binding spec and found the comprehensive documentation for the 'ranges'
property for bridges and then I looked into the pci-ep-bus.yaml and saw only
constraints. So I went with the assumption that each property should have the
freeform wording documentation apart from the constraints for human
interpretation.

But if you feel it is not necessary, then my above comment can be ignored.

> > > Nit: While respinning the series, please fix double spaces after full stop in
> > > comments.
> >
> > These are very old habits and I doubt they'll ever change for me.
> > But it's no big deal and I'll do what you ask.
> 
> We all had different English/writing teachers and what's 'correct' is
> not documented anywhere that I'm aware of. Can we worry about more
> important things?
> 

Bjorn usually cares about these minor details. So I was trying to save one round
of review for Alex just in case. But this one is OK as-is I guess.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
