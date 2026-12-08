Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744422;
	b=VOADFNpedWAvEs8PfBG1wE4o/ep879C72ctMrkHiqyhlbpjodjlL62yIQ2UxxCEbpIhv
	 IvAotEX2ASPlFCb1x/usYV0KP2dVLQcifKDui/dUkhek18BHvfx4q7qA+Vh8UHQK+nve5
	 zcJP71k6s+cwVV1PUMgFSs3OlZ1X+JxLK4mXFXVY1fBKWXXdctDYsOSkVaKBBIvpfQiF5
	 VeaYb1JUMA973Gh43MGq7yHFdnfcqbGbxIAX42ROUwVaNRj0OAhydFH8L+JKxyManhN4i
	 2hSB7ar6H4ISkS64WmZ+9W4faBvl3pd7hZx9HURifp03fVa5W3Das8ubRXa5bMQsWcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744422;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=beswsmnURKoxQs3tSCBrmLU/EU9j+HgTRfI6AuqBWOQ=;
	b=1fQhEKlWtDI8Y8iVZQed9cRmWvlOn+rghHJDFXwJXmayQAwBkFwAC2V4O6l13ar4w0zz
	 OV7TB6lPkeV4fwhNn6imRv8o+NmYfWcUU+Ln/GwDL/M+Ya3yBPJH628eqfDpAorIlIVXr
	 ORpa52xDk5ZhlG57dFjUkSyPfLbEDv0wEwocBEu+KSvj7w8U+GS73lXYE4bokONHV5gkt
	 nYIr3xchoE9a+8B0/AT5czyGjyc6XYLwsjcmiXZDQP7gGaXmhPk006Jfpmh3PhngLyW8E
	 LNGxwqslaQu4/CfOdzeCP3jIogSMwQ5XeHQMmQqoyIl4kXSn64/w1ah2aLMM4OiEmTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HIPuxaH/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE44606A33E
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 15:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIPuxaH/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93DFB1F00A10
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 15:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744422;
	bh=beswsmnURKoxQs3tSCBrmLU/EU9j+HgTRfI6AuqBWOQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HIPuxaH/8NG29egO2Ood9ZxdJktbwLWnQaPcN4A4ngu+nTTQdMbruhSb8f3h0xs3+
	 nibNEslVxbU5W+HUoFswjuiI8talWM9BmJyIfBb+A5yZKj30AHsXMuJxw5fXwNUsIX
	 tHwHR3Cjq7YX9KlOayHQG+K1+4ctnzz16gSuQg7tRGnQZAVKB63RpytupqIyvWoX3b
	 ISsQD/EF6Uz6M22ajW0OgOz3nJKTxRnXYhL86deYi9uz2eEvk8binEapTzHI50ngik
	 7FZx23jvF+1FKEXiYyvxgY7n3mM9v7QU75SH9+UuWRzIKmkiTdYrLb7RJcGi8i2fpX
	 VhCZqOBC1piQg==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c554de631e7so409841266b.2
        for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 07:40:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE2Ugspiv6gukrO2hEUIKNATSnb5+8e77sNcnTAUke7kp+pygvpmvxJnD4NizpeZnmB3dnOEhygyO8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Vs7wdqhTUGPQpb9UiSCenQv/ngwFmpt9HutWffNhRAN72ZHdC
	e/dmkCNHBmgrbhwmyjreL08+aNRoIjCIUSk/yYxmPx2hJtvlOyQd7B2wnEO4T7G/ntR/4Lu5blj
	+KVwW+UhF4wmDyJaIvmtVMsgyNoRnwQ==
X-Received: by 2002:a17:907:d24:b0:c52:7560:ba91 with SMTP id
 a640c23a62f3a-c527560beddmr903388266b.44.1796744421180; Tue, 08 Dec 2026
 07:40:21 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105212412.591931-1-elder@riscstar.com> <20261105212412.591931-2-elder@riscstar.com>
 <179665171109.82809.12982423677725704055.b4-reply@b4> <b41ae534-a4d7-4b49-90ce-19a5f23f697f@riscstar.com>
 <CAL_JsqKXYDCDQpYu-uimOHpXhdprwW80fEQrU4gUjeS+tnMDpA@mail.gmail.com> <axeNsj2UpTgSCjji@debian>
In-Reply-To: <axeNsj2UpTgSCjji@debian>
From: Rob Herring <robh@kernel.org>
Date: Tue, 8 Dec 2026 09:40:09 -0600
X-Gmail-Original-Message-ID: <CAL_JsqJ8ZgZ3+S__TB1602s-VvEDjSbZfYhyiZCOYs_dSSNAMg@mail.gmail.com>
X-Gm-Features: Aa3M54oR1gQ9F46zV3fpZUaeOLipU4Kmmjubp6h10VoHJtxg7YRKv9ohQsVhdW0
Message-ID: <CAL_JsqJ8ZgZ3+S__TB1602s-VvEDjSbZfYhyiZCOYs_dSSNAMg@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] PCI: of: introduce of_pci_build_prop_ranges()
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Alex Elder <elder@riscstar.com>, bhelgaas@google.com, krzk+dt@kernel.org, 
	conor+dt@kernel.org, daniel@riscstar.com, mohd.anwar@oss.qualcomm.com, 
	lorenzo.bianconi@oss.qualcomm.com, linux-pci@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Andrea della Porta <andrea.porta@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:04=E2=80=AFPM Manivannan Sadhasivam <mani@kernel.=
org> wrote:
>
> On Mon, Dec 07, 2026 at 04:19:04PM -0600, Rob Herring wrote:
> > On Mon, Dec 7, 2026 at 2:57=E2=80=AFPM Alex Elder <elder@riscstar.com> =
wrote:
> > >
> > > On 12/7/26 7:55 AM, Manivannan Sadhasivam wrote:
> > > > On 2026-11-05 15:24 -0600, Alex Elder wrote:
> > > >> Move the bulk of what happens inside of_pci_prop_ranges() into
> > > >> a helper function that builds up the value to be passed to
> > > >> of_changeset_add_prop_u32_array().
> > > >>
> > > >> This helper will be used in the next commit to build the ranges
> > > >> property for a statically-defined PCI endpoint devicetree node
> > > >> when it has a "pci-ep-bus" sub-node.
> > > >>
> > > >> Tested-by: Andrea della Porta <andrea.porta@suse.com>
> > > >> Signed-off-by: Alex Elder <elder@riscstar.com>
> > > >> ---
> > > >>   drivers/pci/of_property.c | 126 +++++++++++++++++++++++++-------=
------
> > > >>   1 file changed, 83 insertions(+), 43 deletions(-)
> > > >>
> > > >> diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
> > > >> index 702675672fbc5..b202f45b3660b 100644
> > > >> --- a/drivers/pci/of_property.c
> > > >> +++ b/drivers/pci/of_property.c
> > > >> @@ -8,6 +8,10 @@
> > > >>   #include <linux/of_irq.h>
> > > >>   #include <linux/bitfield.h>
> > > >>   #include <linux/bits.h>
> > > >> +#include <linux/ioport.h>
> > > >> +#include <linux/slab.h>
> > > >> +#include <linux/wordpart.h>
> > > >> +
> > > >>   #include "pci.h"
> > > >>
> > > >>   #define OF_PCI_ADDRESS_CELLS               3
> > > >> @@ -104,60 +108,96 @@ static int of_pci_prop_bus_range(struct pci_=
dev *pdev,
> > > >>                                             ARRAY_SIZE(bus_range))=
;
> > > >>   }
> > > >>
> > > >> -static int of_pci_prop_ranges(struct pci_dev *pdev, struct of_cha=
ngeset *ocs,
> > > >> -                          struct device_node *np)
> > > >> +/*
> > > >> + * Build a "ranges" property value that defines the mapping betwe=
en
> > > >> + * child and parent PCI address space for each of the given PCI
> > > >> + * device's resources.
> > > >> + *
> > > >> + * Returns a dynamically allocated array of u32 devicetree cells,=
 or
> > > >> + * a null pointer if allocation fails.  The cell array is built a=
s a
> > > >> + * of_pci_prop_ranges structure consisting of 8 32-bit cells in h=
ost
> > > >> + * byte order.  It is suitable for use as the value of a PCI devi=
ce
> > > >> + * node "ranges" property passed to of_changeset_add_prop_u32_arr=
ay().
> > > >> + * The total number of cells in the array is returned in *count.
> > > >> + *
> > > >> + * Caller is responsible for ensuring the returned pointer gets f=
reed.
> > > >> + */
> > > >> +static u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *c=
ount)
> > > >>   {
> > > >> -    struct of_pci_range_entry *rp;
> > > >> +    bool bridge_device =3D pci_is_bridge(pdev);
> > > >> +    struct of_pci_range_entry *entries;
> > > >> +    struct of_pci_range_entry *ep;
> > > >> +    u32 resource_count =3D 0;
> > > >>      struct resource *res;
> > > >> -    int i, j, ret;
> > > >>      u32 flags, num;
> > > >> -    u64 val64;
> > > >> +    u32 first;
> > > >> +    u32 i;
> > > >>
> > > >> -    if (pci_is_bridge(pdev)) {
> > > >> +    if (bridge_device) {
> > > >> +            first =3D PCI_BRIDGE_RESOURCES;
> > > >>              num =3D PCI_BRIDGE_RESOURCE_NUM;
> > > >> -            res =3D &pdev->resource[PCI_BRIDGE_RESOURCES];
> > > >>      } else {
> > > >> +            first =3D PCI_STD_RESOURCES;
> > > >>              num =3D PCI_STD_NUM_BARS;
> > > >> -            res =3D &pdev->resource[PCI_STD_RESOURCES];
> > > >>      }
> > > >>
> > > >> -    rp =3D kzalloc_objs(*rp, num);
> > > >> -    if (!rp)
> > > >> +    /* First count how many resources will get a range property *=
/
> > > >> +    res =3D pci_resource_n(pdev, first);
> > > >> +    for (i =3D 0; i < num; i++, res++)
> > > >> +            if (resource_size(res) && !of_pci_get_addr_flags(res,=
 &flags))
> > > >> +                    resource_count++;
> > > >> +
> > > >> +    entries =3D kzalloc_objs(*entries, resource_count);
> > > >> +    if (!entries)
> > > >> +            return NULL;
> > > >> +
> > > >> +    ep =3D entries;
> > > >> +    res =3D pci_resource_n(pdev, first);
> > > >> +    for (i =3D 0; i < num; i++, res++) {
> > > >> +            u64 size =3D resource_size(res);
> > > >> +
> > > >> +            if (!size || of_pci_get_addr_flags(res, &flags))
> > > >> +                    continue;
> > > >> +
> > > >> +            /* Record the size in the range entry */
> > > >> +            ep->size[0] =3D upper_32_bits(size);
> > > >> +            ep->size[1] =3D lower_32_bits(size);
> > > >> +
> > > >> +            /* Record the parent bus address from the resource */
> > > >> +            of_pci_set_address(pdev, ep->parent_addr,
> > > >> +                               pci_bus_address(pdev, first + i),
> > > >> +                               flags, false);
> > > >> +
> > > >> +            /*
> > > >> +             * For a bridge device, the child address matches the
> > > >> +             * parent address (including its flags cell).  For an
> > > >> +             * endpoint device, the (flags) cell contains the BAR
> > > >> +             * number, and the two address cells are zero.
> > > >> +             */
> > > >
> > > > The encoding of the 'ranges' property for an Endpoint node is not p=
roperly
> > > > documented anywhere. Even in the pci-ep-bus.yaml binding, only the =
constraints
> > > > of the property is documented, but not the actual encoding. So the =
driver is the
> > > > only place where this property gets a proper definition, which is w=
rong. This is
> > > > present even before this series, but since this series touches the =
same code and
> > > > tries to extend it, it is the high time the property gets a proper
> > > > documentation.
> > >
> > > I agree with you.  The 3-cell "BAR addresses" are clearly different
> > > from 3-cell PCI addresses, and I think it might have been helpful
> > > to have had that better documented before I began.
> > >
> > > So I will take a shot at documenting this address type (and
> > > the use of a PCI function's BAR number in its first cell) in
> > > "pci-ep-bus.yaml".
> > >
> > > Is there anywhere else you think it should go?  I haven't really
> > > reviewed this code for a month or so, but if it seems like the
> > > code is lacking a good description of the format I'll try to
> > > improve that as well.
> > >
> > > > Please update the 'ranges' property definition in pci-ep-bus.yaml t=
o properly
> > > > define the encoding. Especially, how cell 0 should be defined and c=
ells 1/2
> > > > should be zero.
> > >
> > > I'm not sure the last two of three cells is required to be 0x0.
> > > It makes sense to do that, but it seems to me *someone* might
> > > have a reason to use a different BAR-relative offset.
> > >
> > > (Maybe I'm missing something though--please correct me if that's
> > > wrong.)
> >
> > I suppose we could also have more than 1 region defined within 1 BAR.
> > I would tend to define that it is 0s though and we can relax it if
> > someone needs that.
> >
> > But wait! We do document that the cells are 0 already:
> >
> >   ranges:
> >     minItems: 1
> >     maxItems: 6
> >     items:
> >       maxItems: 8
> >       additionalItems: true
> >       items:
> >         - maximum: 5  # The BAR number
> >         - const: 0
> >         - const: 0
> >
> > The schema defines the encoding constraints which is better than any
> > freeform text. So what is the ask here?
> >
>
> Maybe it is just me. Before reviewing this series, I went through the PCI=
 Bus
> Binding spec and found the comprehensive documentation for the 'ranges'
> property for bridges and then I looked into the pci-ep-bus.yaml and saw o=
nly
> constraints. So I went with the assumption that each property should have=
 the
> freeform wording documentation apart from the constraints for human
> interpretation.
>
> But if you feel it is not necessary, then my above comment can be ignored=
.

Well, PCI bus is a bit more complicated with all the fields in the 1st
cell. It's fine if you want to add some descriptions, just don't
repeat everything that's a constraint already.

Rob
