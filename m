Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380771;
	b=XHY5ng6+vVmjpYIoUAvsj1+MIDf5RL5xnBRd9xRBJpXjFRmSvA8lpRtfY+Iz4Kgfq7T7
	 ETP7DUUFcMHr0eA5kd8Vza0UMLagDvxbOphnuP15BRmmu+wohlgXfL/qCc0QFaPG4nwND
	 FcnfPWoZMSHb8slhvcS+NOB8cz8b9RIIH1QLq6JdwQ4PaPzll0p/MwVatxJ7lPok0a/Jq
	 M0YtDV9Rj8J262Cl5Hanmgs6EfYZC/PQ+4RfeukYH7yYUsSytWijFYWTKkWVj/sOzbV+M
	 hbUwiPn3q2yIy3TNSsxsfBDobdZbCyy3NXsXTK7mDSVtW/V1b0739mUrTGxkIDRK1+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380771;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pu+5YlLg3TzgHYFPGnAtq/95bvmuRIMM/lMZZjE+6es=;
	b=wwYvVNfMWn/wuKJfyhrJAXxNAlsBJTElDVuBhewvJmotO1p4gZxOnb+edyLiJzeZwsEK
	 5VcDGVT/8j1xeUdgDwIzYrn9kscyvZZkyMskI6ImggF/HSYyU+zXHi45IRFsP47lw86MH
	 CeMpj6IAPrD4cXEyXaIs01P4x8MIKd9vni6r1x+WeP74T63Sz57E6yOjVKJLGbF8BOd4d
	 91bBrj2jEUjzsuA/CYkGERA47vmphcbxEza7Hr2LBiIV3Zob8mLVOZ1pyPHYQ4SbU8kei
	 biv7bGZFgzZzJKtjddu/W4uydfFqyIBCxJz/xXI1gIoZfBVA2EPJwMbOMA+4He5P/7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Sq1T82F/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C195606A31F;
	Wed, 16 Dec 2026 00:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sq1T82F/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47A261F00936;
	Wed, 16 Dec 2026 00:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380771;
	bh=pu+5YlLg3TzgHYFPGnAtq/95bvmuRIMM/lMZZjE+6es=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=Sq1T82F/LOEddNV2U3biRNCTRTzo6qgVyPVn/IWI1i8jT2BARR/8xvGSYwsPMnspu
	 UHbHj+Saty2klNnN1CpbL86PKXlG0v7u4UzwOEkuPC2aPO/lVwu7TiofHWBTW0TMOO
	 mhvmbxxkZZa6hQzIoo06NPUNy0eH9Yy4bPBPI6EU5Yg3msLFqkgk40HL+2wJytqvCj
	 wjvNHFQFHsSo2/0c+Ol925AzFaIb7B5QAe2B7/PHxVfZw226t+cf4j3o8TdP1Wle8e
	 MLpCV9IngtZHTEAflnn7r8dyZ4ZZatBYBmB28+r60qlEjwcWhqGx2/NBmPbGUPFckx
	 oi3j+D97XW/Iw==
Date: Tue, 15 Dec 2026 18:26:10 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Daniel Walker <daniel@prophecytech.org>
Cc: "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
	Lukas Wunner <lukas@wunner.de>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [REGRESSION] 7.3: NVIDIA dGPU BAR1 enumerates at 256 MiB instead
 of ReBAR size on Lenovo Legion 5 Pro Gen 7 (Alder Lake PEG 8086:460d); state
 persists across warm reboot
Message-ID: <20261216002610.GA2633756@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <NDNktz1AKq7HBowBVQKaDglTkShXDUXucz_Kn2owZID07aR_jSiXOP1oDwmM-tZAdTUnrVwO5J_h4ewpdTuMQwBFht1XII2mxMiLBUMNDYc=@prophecytech.org>

On Mon, Dec 14, 2026 at 03:46:25PM +0000, Daniel Walker wrote:
> Agreed, the GPU isn't behaving well here. My guess is the 2.5 GT/s
> retrain resets it, so it answers with power-on defaults until its own
> init finishes. Linux never writes the ReBAR control; it goes from 0x801
> to 0xc01 by itself.
> 
> The quirk also reads the device too early, though. PCIe r6.0 sec 6.6.1
> says to wait 100 ms after link training before config requests below a
> port faster than 5 GT/s. Here the first read comes ~30 ms after the
> retrain. Before ff8a969f7dc8, the timeouts on the empty 00:1d.0 port
> hid that.

Huh, that seems like a good possibility.

> Would you take a 100 ms wait after a successful retrain in
> pcie_failed_link_retrain()? With that wait, 10 of 10 test boots were
> good, and I've used it as my daily kernel since Dec 3. Happy to test a
> patch.

I think there are more paths to link retraining, e.g.,
pcie_cooling_set_cur_level(), where we might need to be careful about
this.

I think pcie_retrain_link() itself only touches the upstream
component, which doesn't need the delay, but it looks like we probably
need the delay before any caller touches the device below the port.

> On Sunday, December 6th, 2026 at 3:55 PM, Bjorn Helgaas <helgaas@kernel.org> wrote:
> 
> > On Fri, Dec 04, 2026 at 12:49:28AM +0000, Daniel Walker wrote:
> > > #regzbot introduced: ff8a969f7dc8
> > > #regzbot title: PCI: Legion 5 Pro Gen 7 dGPU BAR1 sized at 256 MiB since empty-port Target Speed quirk skip removed an incidental 2 s delay
> > >
> > > Hi,
> > >
> > > Follow-up with a cause and a tested workaround. Two corrections to my
> > > report first:
> > >
> > > - The range "v7.2..v7.3" was wrong. Mainline v7.3 is not affected as
> > >   far as I can tell; the failing kernels are the stable releases that
> > >   carry this backport:
> > >
> > >     ff8a969f7dc8 ("PCI: Skip Target Speed quirk on clamped ports
> > >     with no link")
> > >     linux-7.3.y:  6ef8cc5c3441, first in 7.3.4
> > >     linux-6.18.y: a3048a0145db, first in 6.18.63
> > >
> > > - I said the timing around the GPU port looked the same on good and
> > >   bad kernels. That came from journald receive timestamps, which
> > >   compress early boot. The real kernel timestamps differ by ~2 s.
> > >
> > > The commit itself looks correct. What it changed on this machine is
> > > how long the kernel waits before it first reads the GPU. With the
> > > real timestamps (7.2.15 vs 7.3.4, representative boots):
> > >
> > >   7.2.15:
> > >     0.5518  00:01.0: removing 2.5GT/s downstream link speed restriction
> > >     0.5788  00:1d.0: removing 2.5GT/s downstream link speed restriction
> > >     1.5788  00:1d.0: retraining failed
> > >     2.5828  01:00.0: [10de:25e0] ...
> > >     2.5828  01:00.0: BAR 1 [mem 0x00000000-0xffffffff 64bit pref]
> > >
> > >   7.3.4:
> > >     0.5341  00:01.0: removing 2.5GT/s downstream link speed restriction
> > >     0.5641  01:00.0: [10de:25e0] ...
> > >     0.5642  01:00.0: BAR 1 [mem 0x00000000-0x0fffffff 64bit pref]
> > >
> > > 00:1d.0 is an empty PCH root port that happens to be scanned between
> > > the GPU's root port 00:01.0 and the GPU at 01:00.0. Its two 1 s
> > > retrain timeouts gave the GPU about 2 s after its own link retrain
> > > before the first config read. With the commit, the read comes ~30 ms
> > > after the retrain. Across my journal, every kernel without the commit
> > > (7.2.9..7.2.15, ~30 boots) was good; 7.3.4 was bad on 5 of 6 boots,
> > > and 6.18.63 was bad once.
> > >
> > > The GPU changes its own ReBAR size during that window. With an
> > > instrumented 7.3.4 (diagnostic reads only, no writes to the GPU's
> > > ReBAR control):
> > >
> > > - The first readable ReBAR control for BAR 1 after the 2.5 GT/s
> > >   retrain was 0x00000801 (256 MiB). On a failing boot it was still
> > >   0x00000801 at BAR sizing, and the sizing mask agreed (low
> > >   0xf000000c, high 0xffffffff).
> > > - With only 6ef8cc5c3441 reverted, the first readable value was
> > >   again 0x00000801, but it read 0x00000c01 (4 GiB) just before
> > >   sizing, after the 00:1d.0 timeouts. Linux did not write it.
> > >
> > > So the endpoint (or its firmware) moves from the 256 MiB default to
> > > the 4 GiB size some time after the link comes up, and 7.3.4 sizes
> > > BAR 1 before that happens.
> > 
> 
> > I don't have any ideas, but this doesn't sound right to me.  I don't
> > think it's legit for a device to autonomously change its BAR size
> > after it starts responding to config accesses.
> > 



