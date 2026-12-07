Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681958;
	b=2pTu9W/lxZJcuoVjG/h3y34nlpWHDc39Yw0R06gjbjkb6f+6Dud8wO46QWeB0BgpONBO
	 Myx5OZfmnvX6dNwcx3CDa/YJ0hTFhL4o4plRVmZ8Tff3b4W/rQq3vFwflbn4vI2BfmsNl
	 2N1c8vpqs3VN+oQJy5o4O7gJ+SDDFF9nd50CfKllFetcHN15cWVnO4YT37/aXFWO5rTvF
	 0oPIt86LU1WLZilusrLlNWCt80Y7+zwd83jM0Uh+s0hMchm1xuLnil22G4jvRmobuLKhS
	 kh3NqsUPbecIDd/nFq9YtLCLGxCrpqjqTYTEEM52ZQdapQqSbKYi2SamRiPY4o1k9UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681958;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=70oV57oyESv4AUUQgn48SKXM0hCRA8eTZhENyGX1rg0=;
	b=b3u7Wll1oj66leBOjuFgyALDZ9nK7aeh3abG3GGBjgjebV1QBa5DE5EoOZzCFyTDoPfK
	 Qjbqv2YzHSC4YXwAKnefgKpuwmbBJoo1ICpFyrfnomjA/aZ1YytASDU79v4bq1awufPgf
	 DeP3Y3XhFFa2gVJJuCGC9tKjlczq0FOJbLkVSj6eXXx1Pp9c+goc/u06QEaOfPf/M2iLr
	 TcLqfv6vAhGiyHsNAVEAfO6YcJuYd2zUlrwHWxb2f2/OPu1fQLhEgpnS/0edJR3zOhqwW
	 0bTd+Wt8V1o2n1b8jHHVPEYAYAn6i8dB/mQgkRrsFip79JMrsqZoRAQeew1InlKcFrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=il9PjIQj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E242606A32F
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 22:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=il9PjIQj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE4D01F00936
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 22:19:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681958;
	bh=70oV57oyESv4AUUQgn48SKXM0hCRA8eTZhENyGX1rg0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=il9PjIQjEVShz4uusrGl1ThzniawSUF/cwHpS+YrMnRtO+u3+itf/6vaeEOGQi2SI
	 sSXYi9hdFJOSy/bv+VF6BnxgxKEP1k+BDzyaFGKxI6TfCeSinj0UQVb7WxiN6EW1xq
	 9zpzQ2cxQFHSCug68yVue48x8AygUDth2RIcQ1wuQPbNdbzCRzfBx5AASZsL+FVh9S
	 6IwIabtpBHJ/mfWyOR/BzYm8z0WeCv1iJfd1raUlYKztCPL9PRetuvsgMhVfnoXgSQ
	 0I0uRE8IKWtP/7USQ1vw6OxNZTVrvfe1V9EnuDTdOEeuizNRRxpI1/OEM+EpE4nvFC
	 Z29Yxmy9CbT0g==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5273da69b9so491745866b.0
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 14:19:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE/JNpe2p1vBf3NcW4ue/SSs2K4eZepSCClDmPhYYe89XfGS+OLuCqgCwo5Q27XZVRk5aA6ch5cGYk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YFD9v8NUJzCbcsB+VF4CM7wd7gxINi/+xXxlEkXAEsq31cLE0
	zs3PAtH/lf9wXvtZVb6Tjsa3du6+bEESHy2MAFZLIDlkdJyXUXW746Cj0UBXII8snmP559/hvRm
	mY16QAveV0616kXDZiyHqhzVl28EADw==
X-Received: by 2002:a17:907:a894:b0:c2a:34fe:ea4d with SMTP id
 a640c23a62f3a-c52622084famr722756366b.25.1796681956463; Mon, 07 Dec 2026
 14:19:16 -0800 (PST)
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
In-Reply-To: <b41ae534-a4d7-4b49-90ce-19a5f23f697f@riscstar.com>
From: Rob Herring <robh@kernel.org>
Date: Mon, 7 Dec 2026 16:19:04 -0600
X-Gmail-Original-Message-ID: <CAL_JsqKXYDCDQpYu-uimOHpXhdprwW80fEQrU4gUjeS+tnMDpA@mail.gmail.com>
X-Gm-Features: Aa3M54rghUxKfMU2Etq-YsFtQJlMzPSRFpv00V1qFXrazHl9UpDkTGbqbWtX_L0
Message-ID: <CAL_JsqKXYDCDQpYu-uimOHpXhdprwW80fEQrU4gUjeS+tnMDpA@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] PCI: of: introduce of_pci_build_prop_ranges()
To: Alex Elder <elder@riscstar.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, bhelgaas@google.com, 
	robh@google.com, krzk+dt@kernel.org, conor+dt@kernel.org, daniel@riscstar.com, 
	mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com, 
	linux-pci@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Andrea della Porta <andrea.porta@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 2:57=E2=80=AFPM Alex Elder <elder@riscstar.com> wrot=
e:
>
> On 12/7/26 7:55 AM, Manivannan Sadhasivam wrote:
> > On 2026-11-05 15:24 -0600, Alex Elder wrote:
> >> Move the bulk of what happens inside of_pci_prop_ranges() into
> >> a helper function that builds up the value to be passed to
> >> of_changeset_add_prop_u32_array().
> >>
> >> This helper will be used in the next commit to build the ranges
> >> property for a statically-defined PCI endpoint devicetree node
> >> when it has a "pci-ep-bus" sub-node.
> >>
> >> Tested-by: Andrea della Porta <andrea.porta@suse.com>
> >> Signed-off-by: Alex Elder <elder@riscstar.com>
> >> ---
> >>   drivers/pci/of_property.c | 126 +++++++++++++++++++++++++-----------=
--
> >>   1 file changed, 83 insertions(+), 43 deletions(-)
> >>
> >> diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
> >> index 702675672fbc5..b202f45b3660b 100644
> >> --- a/drivers/pci/of_property.c
> >> +++ b/drivers/pci/of_property.c
> >> @@ -8,6 +8,10 @@
> >>   #include <linux/of_irq.h>
> >>   #include <linux/bitfield.h>
> >>   #include <linux/bits.h>
> >> +#include <linux/ioport.h>
> >> +#include <linux/slab.h>
> >> +#include <linux/wordpart.h>
> >> +
> >>   #include "pci.h"
> >>
> >>   #define OF_PCI_ADDRESS_CELLS               3
> >> @@ -104,60 +108,96 @@ static int of_pci_prop_bus_range(struct pci_dev =
*pdev,
> >>                                             ARRAY_SIZE(bus_range));
> >>   }
> >>
> >> -static int of_pci_prop_ranges(struct pci_dev *pdev, struct of_changes=
et *ocs,
> >> -                          struct device_node *np)
> >> +/*
> >> + * Build a "ranges" property value that defines the mapping between
> >> + * child and parent PCI address space for each of the given PCI
> >> + * device's resources.
> >> + *
> >> + * Returns a dynamically allocated array of u32 devicetree cells, or
> >> + * a null pointer if allocation fails.  The cell array is built as a
> >> + * of_pci_prop_ranges structure consisting of 8 32-bit cells in host
> >> + * byte order.  It is suitable for use as the value of a PCI device
> >> + * node "ranges" property passed to of_changeset_add_prop_u32_array()=
.
> >> + * The total number of cells in the array is returned in *count.
> >> + *
> >> + * Caller is responsible for ensuring the returned pointer gets freed=
.
> >> + */
> >> +static u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count=
)
> >>   {
> >> -    struct of_pci_range_entry *rp;
> >> +    bool bridge_device =3D pci_is_bridge(pdev);
> >> +    struct of_pci_range_entry *entries;
> >> +    struct of_pci_range_entry *ep;
> >> +    u32 resource_count =3D 0;
> >>      struct resource *res;
> >> -    int i, j, ret;
> >>      u32 flags, num;
> >> -    u64 val64;
> >> +    u32 first;
> >> +    u32 i;
> >>
> >> -    if (pci_is_bridge(pdev)) {
> >> +    if (bridge_device) {
> >> +            first =3D PCI_BRIDGE_RESOURCES;
> >>              num =3D PCI_BRIDGE_RESOURCE_NUM;
> >> -            res =3D &pdev->resource[PCI_BRIDGE_RESOURCES];
> >>      } else {
> >> +            first =3D PCI_STD_RESOURCES;
> >>              num =3D PCI_STD_NUM_BARS;
> >> -            res =3D &pdev->resource[PCI_STD_RESOURCES];
> >>      }
> >>
> >> -    rp =3D kzalloc_objs(*rp, num);
> >> -    if (!rp)
> >> +    /* First count how many resources will get a range property */
> >> +    res =3D pci_resource_n(pdev, first);
> >> +    for (i =3D 0; i < num; i++, res++)
> >> +            if (resource_size(res) && !of_pci_get_addr_flags(res, &fl=
ags))
> >> +                    resource_count++;
> >> +
> >> +    entries =3D kzalloc_objs(*entries, resource_count);
> >> +    if (!entries)
> >> +            return NULL;
> >> +
> >> +    ep =3D entries;
> >> +    res =3D pci_resource_n(pdev, first);
> >> +    for (i =3D 0; i < num; i++, res++) {
> >> +            u64 size =3D resource_size(res);
> >> +
> >> +            if (!size || of_pci_get_addr_flags(res, &flags))
> >> +                    continue;
> >> +
> >> +            /* Record the size in the range entry */
> >> +            ep->size[0] =3D upper_32_bits(size);
> >> +            ep->size[1] =3D lower_32_bits(size);
> >> +
> >> +            /* Record the parent bus address from the resource */
> >> +            of_pci_set_address(pdev, ep->parent_addr,
> >> +                               pci_bus_address(pdev, first + i),
> >> +                               flags, false);
> >> +
> >> +            /*
> >> +             * For a bridge device, the child address matches the
> >> +             * parent address (including its flags cell).  For an
> >> +             * endpoint device, the (flags) cell contains the BAR
> >> +             * number, and the two address cells are zero.
> >> +             */
> >
> > The encoding of the 'ranges' property for an Endpoint node is not prope=
rly
> > documented anywhere. Even in the pci-ep-bus.yaml binding, only the cons=
traints
> > of the property is documented, but not the actual encoding. So the driv=
er is the
> > only place where this property gets a proper definition, which is wrong=
. This is
> > present even before this series, but since this series touches the same=
 code and
> > tries to extend it, it is the high time the property gets a proper
> > documentation.
>
> I agree with you.  The 3-cell "BAR addresses" are clearly different
> from 3-cell PCI addresses, and I think it might have been helpful
> to have had that better documented before I began.
>
> So I will take a shot at documenting this address type (and
> the use of a PCI function's BAR number in its first cell) in
> "pci-ep-bus.yaml".
>
> Is there anywhere else you think it should go?  I haven't really
> reviewed this code for a month or so, but if it seems like the
> code is lacking a good description of the format I'll try to
> improve that as well.
>
> > Please update the 'ranges' property definition in pci-ep-bus.yaml to pr=
operly
> > define the encoding. Especially, how cell 0 should be defined and cells=
 1/2
> > should be zero.
>
> I'm not sure the last two of three cells is required to be 0x0.
> It makes sense to do that, but it seems to me *someone* might
> have a reason to use a different BAR-relative offset.
>
> (Maybe I'm missing something though--please correct me if that's
> wrong.)

I suppose we could also have more than 1 region defined within 1 BAR.
I would tend to define that it is 0s though and we can relax it if
someone needs that.

But wait! We do document that the cells are 0 already:

  ranges:
    minItems: 1
    maxItems: 6
    items:
      maxItems: 8
      additionalItems: true
      items:
        - maximum: 5  # The BAR number
        - const: 0
        - const: 0

The schema defines the encoding constraints which is better than any
freeform text. So what is the ask here?

> > Nit: While respinning the series, please fix double spaces after full s=
top in
> > comments.
>
> These are very old habits and I doubt they'll ever change for me.
> But it's no big deal and I'll do what you ask.

We all had different English/writing teachers and what's 'correct' is
not documented anywhere that I'm aware of. Can we worry about more
important things?

Rob
