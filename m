Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140170;
	b=nZnxLACSAOVo+PGKtSU38Tq0C/qR6/u1hqvx2/CqfSSYjbRb4QJczjpXpjZXFn2APCbd
	 qF53aN5BYJBjH5PeSHoZ7Y9Po7+QLo1XhSCyJmb2EwIUzglnFuVcJyhH3ZmBt1Ax0ZwPd
	 GJ+ysV2R6CjyMNQeUB2/l7HTkiW4nvyBHGTBb/0BTPRfWC9TKpqbYabYOdqtbDnK4qhnB
	 9CRtjNSDXXuDoXDTeWwF1PyKociU+TXGEvi7t2syvPZKyNxHXT+5REiZEYK836bY2IuZv
	 0QbkGMA8ONMqz/m8g/7skgcfYoG599oFvgFmMydDugJyIPm++tqcL5F2GfE8UAnOQGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140170;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=OVVdZt/ypakPtDpU4/5Fxz0qUkxF5Yh8hHQgFGTyUVA=;
	b=U2zDi1b1yAiIje37j720edTmob0OwUugCnGbJr8dOcmjtThX2JEPDGAWTZOS4SJNDDGO
	 lfZACHOsbamcZP2VnqfzqneVgV6N3LoGe9AxqL+sRXKsOqLx0B7M76Mz5I1jU5Qc6duOZ
	 eyZPRkI0lK4HaM/N6+mB8e+15QlZGLKXvzSmZfNIVYzDGBf/MmnsChGNcCI4uQGSKk0qa
	 cduCVx4lrQyYYzCFU+hu0uqYu6AfxMbMi1M7zc6B8bTD9I3hToN5yHBJ7A8jQg4gUw4L5
	 6QHx9J0N6+md/K5WzVjEnLXPIuwT+h8+qSoLX01jRkj+nzMTivFfDP20aboPbaou1og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gH7byGjb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E87606A31A;
	Thu, 24 Dec 2026 19:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gH7byGjb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A0281F000D9;
	Thu, 24 Dec 2026 19:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798140169;
	bh=OVVdZt/ypakPtDpU4/5Fxz0qUkxF5Yh8hHQgFGTyUVA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gH7byGjbBURmk58uvuXSFjsoVKU2mYK+iAaKWI8fHxtFx12HVBlGynHd8fKR7cUoF
	 3EPtnvPsVPUHDTY7lDA8I2WCdsuWGqQ4f+zrChA0whHL/dH+PjbvbX+JrJK+I0a8kZ
	 2i6ia2a4MXnRd75EMhiTnXBfocQ3gRgCwx6GKWfmPdzqLhBtm2aN/rFPXP4w7V/nW3
	 KzJU1PLZVHC24X4YlFtCScZsAxh3rW/0qlERKR8vKLW8I3BUBOq5Z1IqgU1wrtcq6W
	 e5VpbH1ucM85Bf/Yfy1Vd9I9Z7Ph5nXAIu6abMWMVVNG1ZQ4tByoU2GCT/4GggqSu5
	 dHethuqer3/6w==
Date: Fri, 25 Dec 2026 00:52:40 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Bjorn Helgaas <helgaas@kernel.org>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	David Matlack <dmatlack@google.com>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Arnd Bergmann <arnd@arndb.de>, Niklas Cassel <cassel@kernel.org>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: Re: [GIT PULL] PCI changes for v7.5
Message-ID: <ay1laqjLLcimnjYA@debian>
References: <20261223210358.GA4064065@bhelgaas>
 <CAHk-=wiFuSMO_+JfW6ZwNLambKxfLjfcA6cwkKDG+YRdey-TZg@mail.gmail.com>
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
In-Reply-To: <CAHk-=wiFuSMO_+JfW6ZwNLambKxfLjfcA6cwkKDG+YRdey-TZg@mail.gmail.com>

Hi Linus,

On Thu, Dec 24, 2026 at 09:08:08AM -0800, Linus Torvalds wrote:
> On Wed, 23 Dec 2026 at 13:04, Bjorn Helgaas <helgaas@kernel.org> wrote:
> >
> > Xianhu Tan (1):
> >       PCI/PME: Reject invalid PMCSR when checking PME status
> 
> So I did an emergency revert of this commit, because it *seems* to be
> the cause of problems on my workstation.
> 
> Normally I'd do a full bisect and verify and do more testing, but it's
> the morning of Christmas Eve, and I really need this machine to work
> and do some last small things before shutting things down, and that
> means that I did this revert on a strong suspicion rather than any
> truly solid proof.
> 
> The revert commit gives a bit more details, but the gist of it is this:
> 
>     What seems to happen is that the PME comes from a device behind a
>     suspended bridge, so reading PMCSR returns all ones.  That used to look
>     like PME_STATUS and PME_ENABLE both being set, so by pure luck
>     pci_check_pme_status() returned true and the caller resumed the device,
>     which then clears the PME.
> 
>     Now it returns false, nothing resumes the device, and it just keeps
>     resending the PME.
> 

The log in your revert has:

    pcieport 0000:40:03.1: PME: Spurious native interrupt!

I don't know the bus topology of your machine, so I'm going by your description
of a device behind a suspended bridge. That also matches the 100ms repeat you
observed. A Function that has sent a PM_PME, keeps resending it every ~100ms
until software clears its PME_Status bit (PCIe r7.0 sec 5.3.3.3.1).

The PMCSR read comes back as ~0 because a Switch or Root Port in a non-D0 state
terminates all Type 1 Configuration Requests as Unsupported Requests (PCIe r7.0
sec 5.3.1). After 85658db5ce93, pci_check_pme_status() returns false for ~0, so
neither the device nor the bridges above it get resumed. Thus, PME_Status is
never cleared and the device keeps resending the PME every ~100ms. I don't know
yet why the GPU falls off the bus later.

Below is a quick fix to test this. It resumes the device's upstream bridge
before reading PMCSR. 85658db5ce93 is included for convenience. If it works,
the "Spurious native interrupt!" message should no longer repeat after locking
the screen (maybe the occasional log will also go away). Could you also share
'lspci -tv'?

The same problem exists in other PMCSR readers as well. If this fix works, then
those should also be fixed in a proper patch.

```
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 691dd3013c92..ab4d40500bf9 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -2471,6 +2471,9 @@ bool pci_check_pme_status(struct pci_dev *dev)

        pmcsr_pos = dev->pm_cap + PCI_PM_CTRL;
        pci_read_config_word(dev, pmcsr_pos, &pmcsr);
+       if (PCI_POSSIBLE_ERROR(pmcsr))
+               return false;
+
        if (!(pmcsr & PCI_PM_CTRL_PME_STATUS))
                return false;

diff --git a/drivers/pci/pcie/pme.c b/drivers/pci/pcie/pme.c
index 56c22e416788..f2141b874d42 100644
--- a/drivers/pci/pcie/pme.c
+++ b/drivers/pci/pcie/pme.c
@@ -181,6 +181,18 @@ static void pcie_pme_handle_request(struct pci_dev *port, u16 req_id)
        up_read(&pci_bus_sem);

        if (found) {
+               struct pci_dev *bridge = pci_upstream_bridge(dev);
+
+               /*
+                * A Switch or Root Port in a non-D0 state terminates Type 1
+                * Configuration Requests as Unsupported Requests (PCIe r7.0,
+                * sec 5.3.1), so PMCSR reads ~0 unless the bridges above the
+                * device are in D0. So resume the upstream bridge of the device
+                * before reading PMCSR.
+                */
+               if (bridge)
+                       pm_runtime_get_sync(&bridge->dev);
+
                /* The device is there, but we have to check its PME status. */
                found = pci_check_pme_status(dev);
                if (found) {
@@ -190,6 +202,10 @@ static void pcie_pme_handle_request(struct pci_dev *port, u16 req_id)
                        pci_wakeup_event(dev);
                        pm_request_resume(&dev->dev);
                }
+
+               if (bridge)
+                       pm_runtime_put(&bridge->dev);
+
                pci_dev_put(dev);
        } else if (devfn) {
                /*
```

- Mani

-- 
மணிவண்ணன் சதாசிவம்
