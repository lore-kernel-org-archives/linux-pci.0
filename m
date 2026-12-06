Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601303;
	b=XPP8rqfNRuIPoQGpuNJHVcNfDmqxUj5eOV1vbyFhz8x5t4qzobcCuJywGDC5qqq3D0cE
	 EuNHqFl1joOgTgGYrqvKIFus08BKb/Sgps+4eZWFQIfY5bM1vMhCPTv+ZJCnUcrCUSYOC
	 BVtdI4zVTVXajj4OZvybArCZRLtfe3GQLmYaQJSJsCHZHeDLhoG+eE7WjLPOrBXsQU1rj
	 3fARgs8BThRgbJQanh/B7ZCNGCXOQT1lLeo/7tEKvHyw3B5TdbcOahwBKyCzlidec5PVi
	 nDNYsJSZvPUI0BkgQUUsv8BVsS+7dkKMDV13Y0zgTHuGm+7IT2vUngXLZxXekYT3HKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601303;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XL2ERMAz9m6tj7WcuJ/yxU0ho9JArxNfqKsSX2y1H2c=;
	b=PbAtCWJJcYsOCSSisN43T0ZKPuR9JN1EStrAk6NljIem32SnjlgpVXLmO6KNYRa54B2c
	 JN9gG9Kl7Diduy8/rfEhSH3pdgaQn3InA90IT4FSYPBbfbrCOkkkawZb8B/CMTtpC5gIv
	 AydvQtv0df00WJeQBJMU11FaI55L4pTDX59T3gt9RZx80xQSorax88jeb+H579BZtvqye
	 gfN/72X5jzKugxYnEvgIxA6NRm00SAIRzv9xqKw9iYkNvuXpyeu9kIR5XHNWhGKxTgyAN
	 b2kAzghaf6b1341xKEPvBbtaS6fRpfamFkHE+AeEIfeK1oSihUafVF7qxyqjA6mUgDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvN7R7t4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B4D606A31F;
	Sun,  6 Dec 2026 23:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvN7R7t4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5BE61F0092B;
	Sun,  6 Dec 2026 23:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796601303;
	bh=XL2ERMAz9m6tj7WcuJ/yxU0ho9JArxNfqKsSX2y1H2c=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=mvN7R7t42pDibNH3Su+7Ev2g4pY9le/A/h1aXLV7I5KiorPKfmeanYt+gKhkxfzmj
	 73hM3F08VTNnucivGyIPYrFAu/38f4APkLTETEEdwlUpPX22Rgyedf30zYGZv3wDK/
	 V+H8s74O4OF3doopcIsbBowFfpW9sxvMPcQXoc6dx8hUgFSIkTBf4MZzxONxd8OACW
	 5PKypztVWayEM4HRYAaV3d6W0h5ip0IaHepGRkV+0PxNmxs3Q0xQu93AKhIVoRm48M
	 QfZ7B/xjSvKuQ8RDq79v7E2X5W4xYQnctoIIVJigiI7wzhCHSnSq7RDRfMi1iflC5T
	 Gugp4Ni8PTl/A==
Date: Sun, 6 Dec 2026 17:55:01 -0600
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
Message-ID: <20261206235501.GA1296680@bhelgaas>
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
In-Reply-To: <GcK5J3j20zqWaa19DT8Z5Zkzz39LQgOs3IpQ5IzvPGYiFSZplxYM1mb4kUZFwDw83zjScW8SztBcgQB7pMTXjUfZPdvHpoXighO-SQQ6uqI=@prophecytech.org>

On Fri, Dec 04, 2026 at 12:49:28AM +0000, Daniel Walker wrote:
> #regzbot introduced: ff8a969f7dc8
> #regzbot title: PCI: Legion 5 Pro Gen 7 dGPU BAR1 sized at 256 MiB since empty-port Target Speed quirk skip removed an incidental 2 s delay
> 
> Hi,
> 
> Follow-up with a cause and a tested workaround. Two corrections to my
> report first:
> 
> - The range "v7.2..v7.3" was wrong. Mainline v7.3 is not affected as
>   far as I can tell; the failing kernels are the stable releases that
>   carry this backport:
> 
>     ff8a969f7dc8 ("PCI: Skip Target Speed quirk on clamped ports
>     with no link")
>     linux-7.3.y:  6ef8cc5c3441, first in 7.3.4
>     linux-6.18.y: a3048a0145db, first in 6.18.63
> 
> - I said the timing around the GPU port looked the same on good and
>   bad kernels. That came from journald receive timestamps, which
>   compress early boot. The real kernel timestamps differ by ~2 s.
> 
> The commit itself looks correct. What it changed on this machine is
> how long the kernel waits before it first reads the GPU. With the
> real timestamps (7.2.15 vs 7.3.4, representative boots):
> 
>   7.2.15:
>     0.5518  00:01.0: removing 2.5GT/s downstream link speed restriction
>     0.5788  00:1d.0: removing 2.5GT/s downstream link speed restriction
>     1.5788  00:1d.0: retraining failed
>     2.5828  01:00.0: [10de:25e0] ...
>     2.5828  01:00.0: BAR 1 [mem 0x00000000-0xffffffff 64bit pref]
> 
>   7.3.4:
>     0.5341  00:01.0: removing 2.5GT/s downstream link speed restriction
>     0.5641  01:00.0: [10de:25e0] ...
>     0.5642  01:00.0: BAR 1 [mem 0x00000000-0x0fffffff 64bit pref]
> 
> 00:1d.0 is an empty PCH root port that happens to be scanned between
> the GPU's root port 00:01.0 and the GPU at 01:00.0. Its two 1 s
> retrain timeouts gave the GPU about 2 s after its own link retrain
> before the first config read. With the commit, the read comes ~30 ms
> after the retrain. Across my journal, every kernel without the commit
> (7.2.9..7.2.15, ~30 boots) was good; 7.3.4 was bad on 5 of 6 boots,
> and 6.18.63 was bad once.
> 
> The GPU changes its own ReBAR size during that window. With an
> instrumented 7.3.4 (diagnostic reads only, no writes to the GPU's
> ReBAR control):
> 
> - The first readable ReBAR control for BAR 1 after the 2.5 GT/s
>   retrain was 0x00000801 (256 MiB). On a failing boot it was still
>   0x00000801 at BAR sizing, and the sizing mask agreed (low
>   0xf000000c, high 0xffffffff).
> - With only 6ef8cc5c3441 reverted, the first readable value was
>   again 0x00000801, but it read 0x00000c01 (4 GiB) just before
>   sizing, after the 00:1d.0 timeouts. Linux did not write it.
> 
> So the endpoint (or its firmware) moves from the 256 MiB default to
> the 4 GiB size some time after the link comes up, and 7.3.4 sizes
> BAR 1 before that happens.

I don't have any ideas, but this doesn't sound right to me.  I don't
think it's legit for a device to autonomously change its BAR size
after it starts responding to config accesses.
