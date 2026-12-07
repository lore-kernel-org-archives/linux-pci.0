Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669088;
	b=gnEZ1NqM+q06b+gmA7x0Yqp/eDvrP56Q76+iO624q53YymNIa8cOdW+BFFlnPgGaz+Uy
	 RaYxggl/zvP72EEaE7bJ8K/mxW3FD+45wNhALTlKy7uFfS5mEVvxBEzDKPRP2qrxFGXfq
	 KUOSJ41uptFxnmCBWFsuWoj++UdCH/s/ITbTsFaVL4tqN8h7GkJ3bMwhGVzSfd0Vd+lWw
	 n2BdEUXZ9YPkdgtD929hmkgdIbWMafWOa7iiwddglbT4PVkaJevMom3u+lbPfU31GyUtm
	 G4EPpSFfsVnvD+usOjr9Ya9k4+aLPzQwtSfTfoIX4ioiF0LiQEnRRXmIJOkP0uG/ipg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669088;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=vSwn+1V+kRdYWDOzlyB7xwgqd3Il/BZz9wafFeWF8iw=;
	b=y2Ri+fQPOVklGw3oTKq8K1Jr/d5BSm4p/q72qwSV2dH66oPYBRy0RCQF7s1WVjGxnN1J
	 Zrqrzo4yHg2bYrXLN7F5/ECXbLXlIBuYxNIxiQx5Yyd0T0Om2QktnNaxtHiDgDC8Osyjk
	 8rydwkdRqAlDe96sEgA4j83Z3WAt27gg+5un6pIO7/GZbOADW5y8wt53oWh2GmJe4jybk
	 HHIdFCX3mp3DIM/NrhqLDpLKA9ydSZijzW4Ljj4nLWsrB0NT8K7Zbs9Nw2jD26Lc7y9oz
	 6CuCpOxesKczJ5GRYbg04zCUwLpHJwlnRvb1vys+T9nhGQGi6DK0BUacG/+5ObQ0+Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CW+SgtoC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBAE606A333;
	Mon,  7 Dec 2026 18:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CW+SgtoC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B4CA1F0093B;
	Mon,  7 Dec 2026 18:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669087;
	bh=vSwn+1V+kRdYWDOzlyB7xwgqd3Il/BZz9wafFeWF8iw=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=CW+SgtoCk+OfCRuDG7qkThidUojDgVJVF30l4cIrVch69ResdZQdvP92RmrfLIXhO
	 bpxAfvU6sDuTI5BvsA2e7gnme9kYAVTHHXGvZ/8HZWobqotJUhxgxOMxra1a9GVeUT
	 ehRlDKrYaMpD4s65L4pjojrdEU9KZQOFA/3tATze+lKyOOO6WDYhL1IRID+5134EEL
	 y7MEfqd734GFNWnws+gNlMKHrfAyubxDLI+DIU/uI84xCo4pxDPseZflr9krRlHhg0
	 Ncc80aOd4bBzkPkOWSxVEkKj9fvYL+d31NsAkFbSUUczSeDLePjykjOhtl/tCPaLPR
	 XbBosN1S8GxEw==
Date: Mon, 7 Dec 2026 12:44:46 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>
Cc: kernel test robot <lkp@intel.com>, Borislav Petkov <bp@alien8.de>,
	oe-kbuild-all@lists.linux.dev, linux-pci@vger.kernel.org
Subject: Re: [pci:resource 23/31] drivers/edac/i82875p_edac.c:293:17: error:
 implicit declaration of function 'pci_bus_assign_resources'; did you mean
 'pci_bus_claim_resources'?
Message-ID: <20261207184446.GA1344347@bhelgaas>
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
In-Reply-To: <2b200af7-b981-1094-a518-454918d1973c@linux.intel.com>

On Mon, Dec 07, 2026 at 03:04:54PM +0200, Ilpo Järvinen wrote:
> On Mon, 7 Dec 2026, kernel test robot wrote:
> 
> > tree:   https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git resource
> > head:   f3e72ae65605707d433fa96e87afc3594eafe7a1
> > commit: 970e8e3c8ee834ff713fabc71dc1d3ac3cf7708c [23/31] PCI: Remove pci_bus_assign_resources()
> > config: i386-randconfig-2105-20261207 (https://download.01.org/0day-ci/archive/20261207/20261207092922.9M12Bv7u-lkp@intel.com/config)
> > compiler: gcc-13 (Debian 13.3.0-16) 13.3.0
> > reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207092922.9M12Bv7u-lkp@intel.com/reproduce)
> > 
> > If you fix the issue in a separate patch/commit (i.e. not just a new version of
> > the same patch/commit), kindly add following tags
> > | Reported-by: kernel test robot <lkp@intel.com>
> > | Closes: https://lore.kernel.org/oe-kbuild-all/20261207092922.9M12Bv7u-lkp@intel.com/
> > 
> > All errors (new ones prefixed by >>):
> > 
> >    drivers/edac/i82875p_edac.c: In function 'i82875p_setup_overfl_dev':
> > >> drivers/edac/i82875p_edac.c:293:17: error: implicit declaration of function 'pci_bus_assign_resources'; did you mean 'pci_bus_claim_resources'? [-Werror=implicit-function-declaration]
> >      293 |                 pci_bus_assign_resources(dev->bus);
> >          |                 ^~~~~~~~~~~~~~~~~~~~~~~~
> >          |                 pci_bus_claim_resources
> >    cc1: some warnings being treated as errors
> 
> So now that i82875p patch went to the edac tree so of course the remove 
> patch breaks.
> 
> Bjorn, so either arrange with Boris to have the patch here or drop the 
> remove patch until the next cycle.

OK.  The series at [1] includes several patches that remove uses of
pci_bus_assign_resources(), e.g.:

  -       pci_bus_assign_resources(bus);
  +       pci_assign_unassigned_bus_resources(bus);

followed by removing pci_bus_assign_resources() itself:

  platform/x86: asus-wmi: Convert to pci_assign_unassigned_bus_resources()
  platform/x86: eeepc-laptop: Convert to pci_assign_unassigned_bus_resources()
  parisc/PCI: Convert to pci_assign_unassigned_bus_resources()
  PCI: octep_hp: Convert to pci_assign_unassigned_bus_resources()
  PCI: ftpci100: Convert to pci_assign_unassigned_bus_resources()
  PCI: hv: Convert to pci_assign_unassigned_bus_resources()
  EDAC/i82875p: Convert to pci_assign_unassigned_bus_resources()
  PCI: Remove pci_bus_assign_resources()

I included all of these on pci/resource except the EDAC one which is
included in ras/edac-misc.  So the ras/edac-misc branch is fine
(pci_assign_unassigned_bus_resources() already exists), but
pci/resource didn't build because the i82875p_edac.c on that branch
still calls pci_bus_assign_resources() after the last patch removed
it.

I dropped the "PCI: Remove pci_bus_assign_resources()" so both
branches should build and can be merged in either order, and we can
remove pci_bus_assign_resources() in the next cycle.

[1] https://lore.kernel.org/all/20261125230925.2441-1-ilpo.jarvinen@linux.intel.com
