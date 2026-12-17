Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534590;
	b=VoDlb5GJ0AYM0yY0h8oy/g3d5PKx49veqQetzAdXZhab8mQJ8ORLieCJ0W7P+gEpX4E/
	 gLrDkw7dYtL0aCDxI4rOvtXVFVlRGRh09jad2n8ixwODROcGUwqARJIUWyAtuZTjI7SA3
	 1La428ELLDqE4ORrgbt5u2ID+wM+zMAseKNpIBxPNeMYsaYnKFfCL38hLW7AT5ni8RTNV
	 5l0hxpUTCvVsEbUcTS26ewN4b+20BJi9uWqF7vupljFOwzsPCzqDSBz6uCElvxSMXYiCU
	 wyTFqRHlxK/IVsR7qE9gHBAViE9hhglC+mAKH73IrKqh8nClR3yFcBV/X1LsZdL6Btw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534590;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=hFl/4MejtgNlM8gDi+qOymGCsaBqiDI5wAKVzVgnMMA=;
	b=La7keantN+4mlM1ltx+3giNrf3LDVR6WZR5QGSVHs9uaiJ+zpqRG25kMlQqCytCfEgY+
	 oIJdv1CybB/4jaZm6jw2BXxQ2+xImtRbm+wzOD5nxVo4whuXrSViT3kuIk0E5kj2J0c3o
	 RCdL/nXHM/3aBMzRVOA+InrqP9MnDfhMxqKAdNxKxClYLEz3xAOlsPL/8Ws7RQFOLLZPU
	 ckAWIz+fj8jpzJxczSw+7PzaLVi1J20CmpOa1o7XXZSti33JM3FtjhJ6yoAF7m55+H95W
	 ArGxFp1ZSbHVJgoMmzWHh9/5ulc9HTqK5rsV8GvNk5Eq/8vLpsE71lF0wQ5ygVmEIew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGW1ezfv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD9C606A337;
	Thu, 17 Dec 2026 19:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGW1ezfv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C12101F000DA;
	Thu, 17 Dec 2026 19:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534590;
	bh=hFl/4MejtgNlM8gDi+qOymGCsaBqiDI5wAKVzVgnMMA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OGW1ezfvWe8EfPZhgExKlkmmDqMBZixSfrYX5+KLP61rxiMTYqqYDw5A720K8mvhv
	 q/UZ6NMUPTnFsNGuesXmc2x0FFjHcMW/ilO12Fxoy1JGbcGZxKAIs5NwGOgF69HYLx
	 nu4Twxg/kU6sWroety7sx34uS8M44Xt7sRLYqoGFxr1zpfdboojnGTrcbWLITNRfvs
	 UyEJLBUtMo9SZKdEFE6I4vksSusGAOUpQzu7fwe+v+to5Nmj5Pr3N0foZfhrtPS+oF
	 y5H2DmnkayB/tGyxF7J1+7qw08C+Lb5FG+LYrwoKaiekUCKGBIgM3Mx/YZ3Y883Dze
	 KiOsU/9SiVwOA==
Message-ID: <fe4aee42-9251-4c74-9687-c215f38fe10b@kernel.org>
Date: Thu, 17 Dec 2026 13:09:48 -0600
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
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Content-Language: en-US
To: Philipp Plocke <philipp.plocke@delta4.net>,
 Michal Pecio <michal.pecio@gmail.com>
Cc: "Neronin, Niklas" <niklas.neronin@linux.intel.com>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Mathias Nyman <mathias.nyman@linux.intel.com>,
 Augusto Caringi <acaringi@redhat.com>, linux-usb@vger.kernel.org,
 rishabh.jain1198@gmail.com, gregkh@linuxfoundation.org,
 "open list:PCI SUBSYSTEM" <linux-pci@vger.kernel.org>
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
 <20261211194613.1558106-1-acaringi@redhat.com>
 <e40869c6-cc42-4175-983e-79527f888f82@kernel.org>
 <4e8058ec-8e92-416a-a253-22b1835f79ae@delta4.net>
 <01d8b575-51d8-4783-b5bb-27a5e40422c8@kernel.org>
 <32b7eebd-df52-42d3-9edd-c01ced6ad5ea@delta4.net>
 <45971b55-6e2f-4f9c-9abd-d3911777fa76@kernel.org>
 <b423eeb5-c8c4-4c48-806f-29b5a2a5a76d@delta4.net>
 <83d130ff-0bdb-4961-821d-5c70cf126282@linux.intel.com>
 <c915206b-8c5d-4059-9191-5e4dfc9f4c5d@delta4.net>
 <5163ddbe-9578-410f-b187-a2a4e8ee8ff2@linux.intel.com>
 <eabf6d9b-4c77-4562-909a-86bba1cc41a3@delta4.net>
 <cb2bc04d-0536-4569-86d9-7b985e87c64b@linux.intel.com>
 <20261217122801.636af6bb.michal.pecio@gmail.com>
 <600c561f-74e9-45b6-a085-4a5e372b8fb0@kernel.org>
 <62c4fc91-c104-4e30-9342-18ae4f9b916e@delta4.net>
 <20261217181101.62faeb4e.michal.pecio@gmail.com>
 <f117610d-b06b-4973-884e-2d63798a3470@delta4.net>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <f117610d-b06b-4973-884e-2d63798a3470@delta4.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 11:23, Philipp Plocke wrote:
> Hi Michal, Mario,
> 
>  > What's the runtime PM state of this controller when bound and
>  > unbound?
> 
> On Debian 6.12.122 (OS owned commit included):
> 
>    bound:    control=auto runtime_status=suspended power_state=D3hot
>    unbound:  control=auto runtime_status=suspended power_state=D0
>    rebound:  control=auto runtime_status=suspended power_state=D3hot
> 
> So with the driver unbound the controller is in D0, and unbinding it
> before poweroff avoids the warm reboot. In an earlier test, keeping
> it bound with power/control=on did not.
> 
>  > In such case we could try setting the bit on suspend and clearing
>  > it on resume
> 
> This machine is a KVM host, so I can't easily run suspend cycles on
> it. I'll leave that one to someone else.
> 
> Mario, your series fixes it here. Both patches applied cleanly on
> top of v7.4-rc6 with the OS owned commit still in place,
> CONFIG_HIBERNATE_CALLBACKS=y, and my local workaround (unbinding
> xhci_hcd from a shutdown hook) disabled. Same kernel image for all
> runs:
> 
> - default (hibernation callbacks): 2 of 2 clean power-offs, the
>    machine stayed off until woken via WOL. Reboot is normal.
> - shutdown=legacy: 2 of 2 warm reboots, back after about 30 s.
> 
> Since the fallback path behaves like shutdown=legacy, the clean runs
> did use the hibernation callbacks.
> 
> I didn't combine it with Niklas' patch: with your series
> device_shutdown() is skipped, so xhci_pci_shutdown() and the code
> Niklas added there never run.
> 
> Tested-by: Philipp Plocke <philipp.plocke@delta4.net>
> 
> Thanks,
> Philipp

Well unfortunately Rafael isn't really a fan of my series as it stands 
(he sees it at risky as it's a pretty big change).

But this really boils down to what PCI core is doing in 
pci_device_shutdown().

3ff2de9ba1a2e22e548979dbcd46e999b22c93d8 resumes all PCI devices in 
shutdown and I think is part of this problem.

Basically that resumes the device; then calls the shutdown callback and 
leaves it in D0.

My patch series puts it back in D3 because it uses a different path.

Let's try something a lot more minimal.

Does this work?

diff --git a/drivers/pci/pci-driver.c b/drivers/pci/pci-driver.c
index 7efe808cdf0cc..462556fc10a1f 100644
--- a/drivers/pci/pci-driver.c
+++ b/drivers/pci/pci-driver.c
@@ -573,6 +573,8 @@ static void pci_device_shutdown(struct device *dev)
          */
         if (kexec_in_progress && (pci_dev->current_state <= PCI_D3hot))
                 pci_clear_master(pci_dev);
+
+       pm_runtime_suspend(dev);
  }

  #ifdef CONFIG_PM_SLEEP
