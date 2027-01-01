Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798830132;
	b=C8KLg0vz6cZiAEJU85WeycOVTrUisL9RSU0BzxgeawLN24Xn9cGwM9Y7jndBGXGfRbDJ
	 wBJAZP26esFny35d0J4SWtRBUCL97mrG2YRvqjwgWU09zuBc1JrttR9oyy4yKknTKuS50
	 AMK7J8gEfnYinglg7mUZTkpUAcZ2bIYukFTcWNruvEeGFB7MtxmNqzjapEMbWbwA2Jw5+
	 uqiZJYaHn8hqikcHKErktK3FIqdwyPtmnUBoBPlT95ZfsG6xQPPksbTkHaxZLfD4jd8Lg
	 7n+Rhry0NmXQQqq4dHWlBp5estyPXbCzTCAMLbHdTyigTK3cwPBW+6oWTrYMwKEie3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=14eSbvn8WmieTXd9N9fPzabc+x31AP/TKMDO8QaKXX8=;
	b=fexU5MOdvmxlNE67FDE4SxxKgWs/AVhn/U5gNsw24KScqf8agPp0+RXijbhswrlXe7er
	 iwpqSBo04gswY1ELMjBq2EjN/U2JGfSq76pGsZ4W6mTvHOiyK3d7QHS98ij07hxJjNop/
	 Bi25U0knhbb5eQxeTiDyg38upWAeogK28zjO2agsrkWkjBO5doD6JJ4p22PeQvwPHIq+1
	 Dk5u/32KrJblP7gockN4d5VIIuuvUUSIeekkMZYTE2BJ/cW8xdVU+BtfPz0AN3Qs6AR5y
	 aivV6nO78BsEaTGxTPzRZ8d8iai47Tm7EFTfpCXPAL299uy15mLLlThGpLXo+ZC4Xjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ayVyGB9o;
	arc=fail smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF19606A31F
	for <linux-pci@vger.kernel.org>; Fri,  1 Jan 2027 19:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FF19606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ayVyGB9o
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c56c8410f28so1671199166b.0
        for <linux-pci@vger.kernel.org>; Fri, 01 Jan 2027 11:02:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798830131; cv=none;
        d=google.com; s=arc-20260327;
        b=dTsNLTTLKjeUCQKaDvHRoTjzNtJqKkz4xDQQuX1uiP/VaAUbWsLp7bbUX1sh9bC2Bh
         rmzQG5Dj/F+4fl+3qn13CN1iAEMBjYv93BugyBTvA5ASiyjFfpsUiFkPQBs5rvUlYD/F
         wjpTzJhihiG8R28dlQyILNmrx/or+Av2dIN+OUBoUBlNXC509/SxjjpYrqdNDnmKirxk
         SxEZIm6he0lWNpr/dRAw5nUX5QnwHDj/1hTXO6Br0Clsvro/klkz7CY9TBnjABBXLLBJ
         M6OBCdqxjGYnwLerZwt3c8+xD1CeYzinq+bD+XhGhfcz2n9HFfjJhN/B18OZcN8xdXjR
         k3qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=14eSbvn8WmieTXd9N9fPzabc+x31AP/TKMDO8QaKXX8=;
        fh=lPBKmeYh8qmj2l+QOTSE4bPv0tmXiSYLsv77DfD0bws=;
        b=sndja/QqtiVYhPcWIG/kAK78Y2biu3QAdCJOjY0jthRGpgiTtmf1U9mPmswvjwQNyg
         PH1XD2cu+3hGcntcYZOts1z7Vmur8AnWLz/4SXspm6kUIHfDwK47COT++bBiRwGfHxjr
         P0ymcOa3/gN0VB98BsXG3QIYW8lPU0QFGTuIuwyZDsU1WNfATlOFJV0ZZ3GykHV/c5Ea
         ebinnkOCofFF4OUfpOccdBzLolmJGweVFX4NZdVf6dN9YYJpLPlGepfG6+IqkPOTgpD1
         2S5bZlVBj7VannbzRLixJTARlFW21sFRpB5rc1bzhwmqanqBHdNzB4wEkkWREumhPKDs
         QPVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798830131; x=1799434931; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=14eSbvn8WmieTXd9N9fPzabc+x31AP/TKMDO8QaKXX8=;
        b=ayVyGB9oKtz9PaeJsKvqd14lpSl1dLNyca+1bTRb4TJFpIOWTu9U0oue3Qg0sD0U6p
         OjpJYtrVTVFR96aD2f8l6+MEmnABD+FDcuJc60THV6Jk+ELZElpiRvz7u2cX1zwW92GZ
         dVSX1i3KB1ytHaunh294BI+XntJe2IJO9rhehU8s67f4+g5XDGKaVgy6gfzh65Z7sNF/
         rhZ0NxzOVwyGgiUaJAFrjdJuC3zHn5HBkhfCzwJJ69ivrl/jzZeiPdZhECtuDCyS762G
         aS6J63nvkQ+HtAKOTRdTOoB65p3EsjN67XZkveGJc3G7ZHYuTDZmXDmnXcXyTXhahRZP
         fpnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798830131; x=1799434931;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=14eSbvn8WmieTXd9N9fPzabc+x31AP/TKMDO8QaKXX8=;
        b=i1KH0quwHhQMbtousIv2L7mNJVd2Su6VksSJmJI75+Q3TPGCO2wa3gbcs9pJBn0HMF
         x9gyAoFTgtORLwuL96XayNkfDWCxHlEhkM3An2xmSqzTCJhYqVxF9MFFJ1EDE+6G5XZ1
         4xveiDjH/NCGI7nUbViNnsd3zy1Qf50iFG+HecwTzVYvlPGVyACY2wVeqWttaOoZhhTO
         C1VZ2Rd4ksb4BFsv1b1qMlEPcyCPcRgXfrejM71w7QIaTCMN1e0yFpsGOhDIi7ymAzgM
         iIyG47SDd645iLFEeJxnrf0OHIF7HFckm+h+Glnp42quTr5IuoffIgoH9kjszMQON3Fr
         +rXQ==
X-Forwarded-Encrypted: i=1; AL+hErHkT/15uptj3pmc6a//AF0rDkRPRbf8VrAmB5pIMCP0asz8ESe3jfIyAAC77PoOr32vk4zrPdC4g6s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxRqTO9tDgRCmIRSoBkImUat40hicZN1NbXDH/4M26zdxxo268
	iDUDQkAiPXwjyjnwVJ754d5Z+Th+a6+VnW9AGAXwvLEPFOYj94dcbnXRXGHwdCb2y8Ows5eicyS
	FIWDQxomVtd5brivluFAd8cxf7KCmc20=
X-Gm-Gg: AZFdTZdJQHeAjDFripeapsUGPkMIZf6ocRZYRzKEVyjr3W6zQGMxRf10OILW3AEwpHW
	EUMDvywLRkzUUMHeqs83s8On/o0R0HvJthg/afKPySk8GYJPBoNTx2uAhN428HUroOOj5Ocu6CH
	NcHyxDdIGbZHtEMgKtMBbpOw0TmEQfmLHwv0VJ2n1JeVyhoIwc/ZJWXoarBhz3bURYPRwHJoU/V
	4bZ7KFnlK540+7JJCwuFBaY30zbZMYwVHiHdc7hXM5D2TblUjyZOjTOx9VXaOIPMLOOoJKEAD3U
	b/PbWbXgsxhO3AmNAoxc5BEftg+fotP67omp2xkw76pbKouPYTDm5nR9kC4hF/fI8uAuY8uoOkN
	/oIL6y6YV1KcXkZHOscYkeZvLLRRnA/Us6sasOtgbfVnfaUnH6tNwlgmr7N2I3MqxmHRPTju4UB
	655RDiwCWRd7aLnjxN2enbhXfBcJD36u68IQI=
X-Received: by 2002:a17:907:859f:b0:c4c:c62a:b9b3 with SMTP id
 a640c23a62f3a-c59ea825753mr2032944166b.22.1798830130793; Fri, 01 Jan 2027
 11:02:10 -0800 (PST)
Received: from 844359873254 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 14:02:09 -0500
From: Marco Sousa <marcomsousa@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <azfaOuiCn2VdvDaE@wunner.de>
References: <20261231-pciehp-no-hotadd-in-suspend-v1-1-f177211a5855@hsal.es> <azfaOuiCn2VdvDaE@wunner.de>
Date: Fri, 1 Jan 2027 14:02:09 -0500
X-Gm-Features: Aa3M54p4zXOwUsxrYosfHajeKBZrJEc4kOvAy6KKGPvKl3Snd0B_03JwOxfydi8
Message-ID: <CAHRsBfbgfPMpKtX9zzu6oarFhQAPg2EfasqjRiMJO83+5xkCqQ@mail.gmail.com>
Subject: Re: [PATCH] PCI: pciehp: Don't add devices while the port is being suspended
To: lukas@wunner.de, hugo@hsal.es
Cc: bhelgaas@google.com, rafael@kernel.org, westeri@kernel.org, 
	superm1@kernel.org, linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Lukas, Hugo,

I tested Hugo's patch (applied cleanly onto v7.3.6-arch1, exact
diffstat match, local usb4-dock-pre-enum workaround disabled,
pciehp.dyndbg=+p) on my ASUS Zenbook S 16 (UM5606WA, AMD Ryzen AI 9
HX 370 / Strix Point, BIOS UM5606WA.321, 0000:00:01.1 [1022:150a])
with an HP Thunderbolt Dock G4 (8086:0b26 + igc 8086:5502).

It prevents the s2idle hard hang and the "parent 0000:00:01.1 should
not be sleeping" race from the exact failing precondition
(0000:00:01.1 stuck in D3cold with PCIe tunnel 0:5 <-> 2:9 already
active and 0000:01:00.0 / enp96s0 absent):

  [  175.215832] pcieport 0000:00:01.1: PM: calling pci_pm_suspend
  [  175.216968] pcieport 0000:00:01.1: power state changed by ACPI to D0
  [  175.221269] pcieport 0000:00:01.1: PM: pci_pm_suspend returned 0
after 17699 usecs
  [  175.221394] pcieport 0000:00:01.1: pciehp: Slot(0): Ignoring card
until resume
  [  175.251290] pcieport 0000:00:01.1: power state changed by ACPI to D3cold
  ... (Last S0i3 Status: Success, pm_wakeup_irq: 9) ...
  [  175.291025] pcieport 0000:00:01.1: PM: calling pci_pm_resume
  [  175.292023] pcieport 0000:00:01.1: pciehp: Slot(0): Card present
  [  175.292079] pcieport 0000:00:01.1: pciehp: Slot(0): Link Up
  ... (0000:01:00.0 and 0000:60:00.0 / enp96s0 came up at 1000 Mbps) ...

Tested-by: Marco Sousa <marcomsousa@gmail.com>

Three observations from the trace that may help with v2:

1. Why this happens even with pme_is_native() == true: 0000:00:01.1
   is runtime-suspended in D3cold with the docked PCIe switch already
   behind it. pci_pm_suspend() calls pm_runtime_resume() ->
   pciehp_runtime_resume() -> pciehp_check_presence(), which queues
   pciehp_ist. Here pciehp_ist ran 68 us after pci_pm_suspend()
   returned (175.221269 vs 175.221394). So pciehp_prepare() blocking
   hot-add before pci_pm_suspend() is what prevented the race;
   disabling interrupts + synchronize_irq() in pciehp_suspend() alone
   would still race unless pciehp_runtime_resume() also suppresses
   hot-add during system suspend.

2. Caveat with pm_suspend_target_state != PM_SUSPEND_ON: in
   kernel/power/suspend.c, pm_suspend_target_state is not reset back
   to PM_SUSPEND_ON until platform_resume_end() (line 550), which runs
   after dpm_resume_end() / pciehp_resume(). Gating
   pciehp_handle_presence_or_link_change() on
   pm_suspend_target_state != PM_SUSPEND_ON would also drop the
   pciehp_check_presence() call from pciehp_resume() unless deferred
   past platform_resume_end().

3. Minor note in Hugo's patch: because pciehp_resume() clears
   no_hotadd and re-enumerates before dpm_complete(), the newly added
   switch logged:

     [  175.310892] pci 0000:01:00.0: Suspicious
device_wakeup_enable() during system transition!

   Deferring the missed hot-add re-check (and clearing no_hotadd) to
   pciehp_complete() might avoid that warning too.

Thanks,
Marco
