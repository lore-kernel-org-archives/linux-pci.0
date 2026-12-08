Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796750407;
	b=EPUKGEUAUXVI1ytOeiJx1Oa6dbEnZLaczP6d6EeaGbAVIs+xQJytEWIzEncKuuVLLT3P
	 3OlqIoI5WcWJGwx9VwFi1VuJBae/PsH/BtdMqRkHxq6KHF8vt0Vc6AZpAtYrz6wjxcYIR
	 9XAUHWTBMzh4Hoqa1+NOZIpRrWAqHERYSfoN8Hq58z3AuYiYCvEKp2ysAd7jF4vVNA6OL
	 vl3DqJ8UabhPMbYE5rSi0VOzpENeuu+CL2yOXyrPzLPuHSxc8qJUBkJTZFvmBwgmikddx
	 gW3TBrUxxBjW4UnxL9o9VyazvLyqLJvZ+z0LwTXwmir6sn09YIxCBwn+mx/78iFIVlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750407;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=PnvA/rciFJQ1xPGK0cTLbbObjm/95lplAakG/1TtrCs=;
	b=Cp5Z/3tiB35jKUmi+gOn/PmmWCaoyuiJ5QKBbLCGPb3j+NYYvWNzqlyFEL7hnv7IaCU5
	 lCZsrWAiOSrVeNuyZxAUt7+5MTmHcT2YmZw2l9dVRDXjggVPdiYfCiZoIKTpb/tznTBzS
	 qO9YoiphYN4Vu3VllSNvHtQ2s1kWc7hiaN8ipDA6KVhTx4kuVTGCvWdWEkcbqlqTCmjeo
	 cKED/E36ql06a63l+LoUALyC/zJI/I94K2iIDxmTVHcP/hDyB8mtS+XfxvaA1kMHV6OQL
	 ppjnp4UnvIY+BR4WmFYbbgarEtJD8upTLnOC7nKGRCOO1/+cJt8huFlOP11PUkkorMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Mm94Pd7Z;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE85606A32D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 17:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBE85606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Mm94Pd7Z
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8ElLhZ2252019
	for <linux-pci@vger.kernel.org>; Tue, 8 Dec 2026 09:20:06 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=PnvA/rciFJQ1xPGK0cTLbbObjm/95lplAakG/
	1TtrCs=; b=Mm94Pd7ZVnTuVLyev1jS9z3JRZNsxYwYLdQS/Ze+a148daQUlz/kb
	CeddURwLPOJC5E6Fu3dpHhkb2llGZ2chWTqWOBioscryCQMF7TycentlGc/iQAU/
	T0f8nKR8lqqCnY2mOsVZ83zKueAR4H8KCx9Uf+C5VW5Of8ZFGvSg+puTYpof3kDM
	UEFdL0KsBP5I6s9gYzmhr1cIhHr6xAZAfuuDWSGXH1ry1z7Qif3EXvtXzBmW6u9s
	XHJgJEkNZ8zAYrMOyQgK5EDHnWwY3h8EhYXFjljHCr8Kjtp7tSX4fia7Dmvlcb63
	JbIF9K13ydjeIhm1KzDBXm//5DXCUwzXQ==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jekych6va-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 09:20:06 -0800 (PST)
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-86287b38a31so128126a34.3
        for <linux-pci@vger.kernel.org>; Tue, 08 Dec 2026 09:20:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796750405; cv=none;
        d=google.com; s=arc-20260327;
        b=X20m2BbzQWB2YL7QeX+iAVWLxrRJVNdf4e1+Hg6Sa0qwkFOON4yzs7CMuDNkjobwCM
         BY9imHDdpUFr0hp/AhNtitlG08yur550TkbxT5O6szQSseM5d1ZRRVwQIVG7gXE6mpAl
         EiP0v2pAG6dsy1Sd+8fe/6oiEofdIh3MbjC2kKP2K6KPc918DYXgBXF0GVbZ36i/cZfh
         33tb1jsaMMHLKwKvZFshWH3ViIQW9Q5mTCwnJEqcXzW3z2c476s19UQUMIyC0VQhJ6EL
         6EMiGFvu/HkgkyXVMNnL7PQU4M+rsrIa8Iq5qfj6pCo21A855Y0CrF89vIkmPkw9vxHv
         w3iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=rIPttiCTrdJtSWJKJOHlTMKtc4zjxyxNpEUH7/PFn88=;
        fh=pj7M8WFLir9d8bc96ebCmiHwX6z5JsncBWp5wwGvQQI=;
        b=LxpqIlC9E7LEZ4MhEYVJL8FEO67J5L0EwXS+rpfGDMYMY4Zpsv78Fh9tU8xWURcTpg
         UZOiV0kcP+F+NJT/zlfrQMBqm+aWMKc5YLDY2SU13SOfKzzYqifP+LhR1qnUgkQ0K/L3
         ETmic96niYNoHrl6GUVein18ODhz8uujJksd3+BRl/mYuUQFySifgt8MFDZHFsr5OvGw
         GiB8PIcEe4pLloBGA4ukZ14U2y8QXUoQ5qyq31+rHdILlkR6A148ItD0vwfGxORyU1xN
         iBUnoAgE/BS6I0aPdNHDqcyMU0X8u8+vSrMqKrHNWerJMukfS7wVttbpsBsQ2RLhloys
         PClQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750405; x=1797355205;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rIPttiCTrdJtSWJKJOHlTMKtc4zjxyxNpEUH7/PFn88=;
        b=IB5a4X9LC1O/DVIax+r2o/sRwW4+4beaVMXdm4U3xAbvnaVgzt2OGpJBk7Ez9ypvPh
         pSo4oeHiwlBPd6aLawzoQUMF20rZ6yzSJZyhGu2NrUk66PICwEI5byUegQy4Izj078rj
         yOWI+cN9JdmSyBBVxFOmVRyHaX9TmDBMBwUFFfCiahlThaeLFWy2TjYHSwv02X5dB8lL
         +d1ZadVE3azHZuuMTjy6lhDyiWnyDc9wthj5ax9FloFFOTqKVx7p60KbjwPxJNAYAn7K
         NdlvkT2SHJnanYmsrs2MS4TbZgmwOvx9+WSHdmRC5hoC2EMj+LdpPhaHVB92z/7KjVJY
         DuLg==
X-Forwarded-Encrypted: i=1; AL+hErEloME/6jXu4P/rX5J1Ro4y+tzb0uIW0h0qKtSoH16WWAkGkMB6eZssXQG1HWn+pz9Q0LSUhlBTVfc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/brPIF6I/LWAN+LO7ayGCx6cw3J9FvZPtPbdl14Dsp2k1Z2yRW
	Pxp+kGaZlt/gk9xPOg757r0/UfiNK3BkeiF6N9Wr9efgSsrdy2TR/hiAJpEp+Xus/Om43LubAAQ
	bbWxTM9DeZF3Ic0MVQXkV1LCuYTDn1ibDdHKFe96k0EohNGydsnHeSpZn1BrBO/1+1fdI74Wngb
	vA0FK8nxJ4IrgSJFG9RbD/FljvTawYCGf7DaQ=
X-Gm-Gg: AZFdTZcVDRADx6cC9rRQgS0f692ZH8xmdbyXOWfIqb8OPHzA6Das7HpxtM9N/rZOE+D
	SFMv2fnhK88wpwDX+Xs7Y2Nzn4jsYWr9jGhNmynRKVNGbihEPYy/XY+nMWFjMCZTRSCwh9oSako
	AurYbFv3yiVGqxU0wjiwOmt3DIyKRLiUHrWsCCxB9QDEbkfzdJtxHZQGQ2vJk=
X-Received: by 2002:a05:6830:4407:b0:862:c685:849a with SMTP id 46e09a7af769-8643bed59a1mr52862a34.0.1796750405170;
        Tue, 08 Dec 2026 09:20:05 -0800 (PST)
X-Received: by 2002:a05:6830:4407:b0:862:c685:849a with SMTP id
 46e09a7af769-8643bed59a1mr52828a34.0.1796750404581; Tue, 08 Dec 2026 09:20:04
 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260731211601.3033906-1-zhipingz@meta.com> <20260731211601.3033906-6-zhipingz@meta.com>
 <f4ff7ced-63b6-42e6-8e01-9f01d2e59843@huawei.com> <CAH3zFs24esHCGA=wPrkiH8oKQCv7SnOwcBbkMxrOEvOVtwstYg@mail.gmail.com>
 <20260924233058.GA163130@ziepe.ca> <CAH3zFs2rhg6-b-pVDps1V8LsM4Dn48t4J4LFVyKOZtT4axdY=Q@mail.gmail.com>
 <20260928172939.GK163130@ziepe.ca> <CAH3zFs1mCujYjB=5ywo+huAjPJZQoe9u7NM4evNRYr5_ZQbcXQ@mail.gmail.com>
 <20260930121349.GD3401365@unreal> <CAH3zFs0-5yZzquCAS+RA=jerok3fikWs+hJMnp_91D37ccFtUw@mail.gmail.com>
In-Reply-To: <CAH3zFs0-5yZzquCAS+RA=jerok3fikWs+hJMnp_91D37ccFtUw@mail.gmail.com>
From: Zhiping Zhang <zhipingz@meta.com>
Date: Tue, 8 Dec 2026 09:19:53 -0800
X-Gm-Features: Aa3M54oZ8y4UBkcvoqGkgChUA5yCQbOcJSG-d8UBIzGPQ6T4TwsCwtdU5NF5hrY
Message-ID: <CAH3zFs23ZR4_1DMkzZYDpdTgehG8JKNrPV2uNgBECR7yq=DhbA@mail.gmail.com>
Subject: Re: [PATCH v13 5/5] RDMA/mlx5: get tph for p2p access when
 registering dma-buf mr
To: Leon Romanovsky <leon@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, fengchengwen <fengchengwen@huawei.com>,
        Michael Guralnik <michaelgur@nvidia.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Christian Konig <christian.koenig@amd.com>,
        Alex Williamson <alex@shazbot.org>,
        Bjorn Helgaas <bhelgaas@google.com>, kvm@vger.kernel.org,
        linux-rdma@vger.kernel.org, linux-pci@vger.kernel.org,
        dri-devel@lists.freedesktop.org, Alistair Popple <apopple@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfX7UjQlUilf3kq
 AWNyR/H9egaaOD7Gxh1z+SuyBcRMomgjPAvw52JT9FR7zYIYgw0ZtFwggYGKWOl1AZ2kGOWV6sY
 3KCTuitTGldoSscOCE53rvwgmGz8Ydw=
X-Proofpoint-GUID: qkpB_WAS2cSaajDPyZvH3xMVKJRCiMU7
X-Authority-Analysis: v=2.4 cv=JthkP84C c=1 sm=1 tr=0 ts=6b183c46 cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=4h92JMTCafKA-fb_NiOh:22
 a=VwQbUJbxAAAA:8 a=Ikd4Dj_1AAAA:8 a=VabnemYjAAAA:8 a=9jRdOu3wAAAA:8
 a=Dtomo983SWIi2ZQXzWIA:9 a=QEXdDO2ut3YA:10 a=eYe2g0i6gJ5uXG_o6N4q:22
 a=gKebqoRLp9LExxC7YDUY:22 a=ZE6KLimJVUuLrTuGpvhn:22
X-Proofpoint-ORIG-GUID: qkpB_WAS2cSaajDPyZvH3xMVKJRCiMU7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfX7tmc7fK20uHF
 y/jEt6aq7TBWTeLoZX2ajQibcw2+SkfSDcaowKQEDOboFmXP/XbFI7YjrsmQ33KGZ0BsFDt5aWS
 SuzrqMVNdRJd8RAQgpgf9zAMc5OtD/MS7tfrFTTVGqu2B6YXxs3milTA3NBTqOkZEbSWf6l5PlU
 dVp7xTmzrpYiXEdJOngU6B3pALXeDOMoMhw+t7muEOzj+2/M0/8MVQfGbZKHMA3Xcr2K/IFqnMP
 hnBaE3D27h25nTmPKBFzSxy2zVPwCEV8cs67H6SjEW8zuxlYsHYexiJlkd/qlRITRmB9HwKrnmU
 d56kqbGXt5jZHhO2+Ih6r1GpDLib95kxExBzPyp+ebgZqPuIqUQiwjZtPP/mANJ5gfn9kSokWjD
 lLhW7XDVGFZlDMJr/Umipqjf9iPQh1Dyecy6Ri/zZUHxFGCxK/Ms791uBwQXhlKb/nqAJ8A+HIu
 rlpou8tuSJkJaf9U6mw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01

A quick update: I=E2=80=99ve implemented and locally tested a v14 prototype
that moves TPH selection to map time and checks the actual mapping=E2=80=99s
direct-P2P eligibility. I=E2=80=99m following Alistair=E2=80=99s latest RFC=
 before
finalizing the integration:
https://lore.kernel.org/dri-devel/20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0=
-b672717c7fc9@nvidia.com/

The mapping interface is still evolving, so I=E2=80=99m holding off posting
v14 until I can adapt and retest it.

Thanks,
Zhiping

On Mon, Oct 5, 2026 at 2:33=E2=80=AFPM Zhiping Zhang <zhipingz@meta.com> wr=
ote:
>
> Hi Leon,
>
> Sure, I'm happy to explain the TPH side. I see you've set the dma-buf
> patches aside for now, so I'll just put the requirement on record
> rather than ask for a particular API.
>
> On the mlx5 ODP path the mkey must exist before the first dma-buf
> mapping, and its ST index and PH are fixed at creation. It's the same
> ordering problem you have with ATS. At that point mlx5 needs the ST/PH
> tuple and an answer to Jason's question, whether its traffic to the
> buffer is routed directly (PCI_P2PDMA_MAP_BUS_ADDR) rather than
> through the host bridge. What mlx5 needs there is the answer, not the
> exporter's p2pdma_provider. Wherever the route gets computed is fine,
> as long as the result comes back for mlx5's own attachment.
>
> In my earlier reply to Jason I said a later attach doesn't change an
> existing importer's route. Christian pointed out in the patch 16
> thread that it can, because the exporter only commits the access path
> when the mapping is created. I was wrong there. The mlx5 patch
> re-queries the ST/PH under dmabuf->resv after each
> ib_umem_dmabuf_map_pages() and fails the fault if it changed; with
> vfio-pci the tuple only changes if the device owner sets a new one.
> The route check belongs in the same two places, which I think is close
> to what Thomas suggested.
>
> Alistair, adding you for visibility since you're picking up the
> mapping-type work after LPC. mlx5 TPH would be the second user of
> whatever lands there. I'm happy to help: I can implement the TPH side
> on top of it and test on a CX-8 and a peer endpoint behind a PCIe
> switch, including analyzer captures of the TLPs, or I can take on a
> piece of the work if that's useful.
>
> Thanks,
> Zhiping
>
> On Wed, Sep 30, 2026 at 5:13=E2=80=AFAM Leon Romanovsky <leon@kernel.org>=
 wrote:
> >
> > > >
> > On Mon, Sep 28, 2026 at 02:47:46PM -0700, Zhiping Zhang wrote:
> > > On Mon, Sep 28, 2026 at 10:30=E2=80=AFAM Jason Gunthorpe <jgg@ziepe.c=
a> wrote:
> > > >
> > > > >
> > > > On Thu, Sep 24, 2026 at 11:17:57PM -0700, Zhiping Zhang wrote:
> > > > > On Thu, Sep 24, 2026 at 4:31=E2=80=AFPM Jason Gunthorpe <jgg@ziep=
e.ca> wrote:
> > > > > >
> > > > > > >
> > > > > > On Wed, Sep 23, 2026 at 11:24:56PM -0700, Zhiping Zhang wrote:
> > > > > > > I don't think this belongs in the importer. Every in-tree dma=
-buf
> > > > > > > caller of pci_p2pdma_distance() is the exporter, in its .atta=
ch,
> > > > > > > clearing attach->peer2peer -- amdgpu_dma_buf.c, xe_dma_buf.c,
> > > > > > > habanalabs memory.c. There is no importer-side caller.
> > > > > >
> > > > > > Right, and they shouldn't be doing that, but it still has to be
> > > > > > checked that the st is going directly to the peer device not th=
e host
> > > > > > bridge. Not using the distance, but by the PCI_P2PDMA_MAP_BUS_A=
DDR
> > > > > > indication.
> > > > > >
> > > > > > I fear you will need some of Leon's series to make that happen.
> > > > > >
> > > > > > So probably the proposed change to dmabuf ops is far too simple.
> > > > > >
> > > > > > Jason
> > > > >
> > > > > Hi Jason,
> > > > >
> > > > > Thanks for the comments.
> > > > >
> > > > > Agreed -- the tag should not be handed out unless the routing is
> > > > > PCI_P2PDMA_MAP_BUS_ADDR. That can be enforced conservatively on 7=
.3
> > > > > with two changes. I can fold both into patch 4.
> > > > > ```
> > > > > In drivers/pci/p2pdma.c, make pci_p2pdma_map_type() callable from
> > > > > tristate VFIO_PCI_CORE:
> > > > >
> > > > >     EXPORT_SYMBOL_GPL(pci_p2pdma_map_type);
> > > >
> > > > No, that's been rejected several times already.
> > > >
> > > > > and in drivers/vfio/pci/vfio_pci_dmabuf.c,
> > > > > vfio_pci_dma_buf_get_pci_tph() gains:
> > > > >
> > > > >     struct dma_buf_attachment *attach;
> > > > >
> > > > >     if (list_empty(&dmabuf->attachments))
> > > > >         return -EOPNOTSUPP;
> > > > >
> > > > >     list_for_each_entry(attach, &dmabuf->attachments, node)
> > > > >         if (pci_p2pdma_map_type(priv->provider, attach->dev) !=3D
> > > > >             PCI_P2PDMA_MAP_BUS_ADDR)
> > > > >                 return -EOPNOTSUPP;
> > > > > ```
> > > >
> > > > Also no, this has to be done via PCI_P2PDMA_MAP_BUS_ADDR which also
> > > > enforces putting the determination in the right place in the code
> > > > flow..
> > > >
> > > > > Two properties are worth stating explicitly:
> > > >
> > > > Ah! AI!
> > > >
> > > > Jason
> > >
> > > Thanks Jason, I see what you meant by Leon's series now:
> > >   https://lore.kernel.org/all/20260928-fix-p2p-acs-v4-0-v8-0-404453b9=
c435@nvidia.com/
> > >
> > > Looking at v8, it seems patches 1-4 can stay functionally unchanged,
> > > while patch 5 uses dma_buf_p2pdma_map_type() on its own attachment for
> > > both the initial TPH query and revalidation. Is that what you expect?
> > >
> > > If so, would you prefer that I wait for Leon's series and rebase the
> > > whole stack on it, or split the series so patches 1-4 can land first
> > > and patch 5 follows after Leon's series?
> >
> > I would like you to join me there and explain to Christian why the
> > importer needs access to the exporter's internals.
> >
> > You are already second user for the same functionally.
> >
> > Thanks
> >
> > >
> > > Thanks,
> > > Zhiping
