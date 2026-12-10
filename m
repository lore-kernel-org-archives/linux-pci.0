Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923551;
	b=CP16eAEQfRD0PhfM+3MHUR7NuXygYMy0lINxf1hk/LUcoutVeZJfXW+bGO0Wi981e7kw
	 YPvKtAVNTxSCc8D5UNCRLJnLVY3/aMclV/o+UCvAKIbcwkjfx24SL48t7XT1HSKn5BvBp
	 ZfhlZpvT3wdNK4qst4SR+eO4pRC5LvsijHnFQ0OD3BWLfQ+S+lrOnIFkTEwHM9hMctGOP
	 rOgFwzqkWgeQfIVahr/Gdl4Fa4sdoP/beMNlcpHxehiFlWyeUtjt42GJj0t2KaKwvH/Fk
	 Rq7Li7vq7plUmurAyVw19cbv6hM/2++tMYE2aCYUmMNNoHhGLh4cgCnxnadyYsZjAkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5RsoXjgGh0GDx7MhBCw8ntIE2czR5inHEt5ncvIa4Vc=;
	b=gZ0rbUdMXfacMmciLi23PJMTjIm9N1/8RlufsBDx2amkvQxhQD5FfI6prZgqqbtFzfAp
	 er4E5SBAOdJejF8o+fahDYMwW3lVVRGBtS76s6KlGl2E4kvl3Fzg6zRL9bW1elNIRwRbF
	 BYO1Inc8F8BGx3ElC4uxNpMSJI9LWKclR6cv4b7EOAKuBREunK6ytXMH6tdGOWaegYemv
	 iJPww0AWk10SluXYyLm/FYEyjjFXK9e1ZhB+scdwKY4sgRnyfaQXDlqKkmolvOkclVU45
	 ecbKsGYgxYaTPhA4W3O46TpxsnQ/KgZSwuCETzJhE2yXKw6nSjobXZ6LoMVwEkTNQAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UwBUtAdz;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE205606A325
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 17:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE205606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UwBUtAdz
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb86c39250so51626a12.2
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 09:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796923550; x=1797528350; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5RsoXjgGh0GDx7MhBCw8ntIE2czR5inHEt5ncvIa4Vc=;
        b=UwBUtAdzheaLS6paQCiBMn8NoTafczX4FD+aT6kihppRhIUVCfI0gp6cHZprByL5J1
         6fwa3fryJXgwq0h3urF52XaVDsGPJCYQLRjwA7YMulQy1ceL9DBmGSRUoAEX+dFon0bl
         vXAXNsFnNyEc6SUymi4r3aVXFFpn2+jecjRdZhcgKixpUw9kVl5D1gwbJSsO0bKE/BFq
         HI8UtZhFHjXrnCOjbI8Q8EFJgwk6jB74gPP+5sSkmMXs1/72Pk0AnaP3uKHBXd7AIPd3
         J+DgQuh82y4dZpecMhJ3W0s9JvAIygY+U6MyHUyQ1ipXFR4Ua43BTH/doP+8D9WPQO0r
         0xwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923550; x=1797528350;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5RsoXjgGh0GDx7MhBCw8ntIE2czR5inHEt5ncvIa4Vc=;
        b=J3jQShOn1pbHpa5YIIew5N5KTnq/h3KkuF78Ov9HIBr4W+xCLnUATnnOHdUe0c76ZB
         qyMoF1EQo35NaIcC6BVkLkP/lp9Gkn59JoD7ftG1/j3x9AkG0T39fFvWs04mUBtogVn3
         Q7eHanSfl/M05yXAkpmL8FMPNO+97jOqIctDSjrAiysY6dAy7v6ekXaMsI6xdczk0cqc
         f5uBXO0Thxi/xUxF85qmvwerweRUW0IgA0jDswBhzkl5GV3xSLx8e0kNdgJ1+hny6X8+
         R2T6/STjS4/8HGuFjDnZ0FFEt6DgrzPtRvQ7k3ll86WrC2oCsOrD/0YcPdXyVGn9dcVY
         wGdg==
X-Forwarded-Encrypted: i=1; AL+hErGOqS/vojO1jLe6jWYTZ0i2jFIsUgcRq+GJZK1VSC6F81meOB45MB1XopI12vkooeDYHtOBTUZzpEM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hx4y2Td2eEGb3v5v7pISQ6uJEor+uQZ3tmtoaWe62NFnH/9lc
	wZjNRrDefvTkKu/PcD1rhecHo3EFIzl9VBDn1Nbx4TrqEG7e5whUWOAA2dLc2HVTxCEgbEl3Jzv
	8rk7WQqVCHBAY8hjr3eOtdtOD+pdknYdvIQ==
X-Received: from pgca11-n2.prod.google.com ([2002:a05:6a02:638b:20b0:ce1:754c:5d07])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:e68e:b0:41c:37c9:d899 with SMTP id adf61e73a8af0-41c5c7b62d0mr7661925637.91.1796923549856;
 Thu, 10 Dec 2026 09:25:49 -0800 (PST)
Date: Thu, 10 Dec 2026 17:25:49 +0000
In-Reply-To: <20261130014520.165938-1-tianyaxiong@kylinos.cn>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130014347.164678-1-tianyaxiong@kylinos.cn> <20261130014520.165938-1-tianyaxiong@kylinos.cn>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210172549.3450415-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 3/4] PCI/ASPM: Disable ASPM left on by firmware after a
 HEADER quirk
From: Priyank Rathod <rathodpriyank@google.com>
To: Yaxiong Tian <tianyaxiong@kylinos.cn>
Cc: bhelgaas@google.com, mani@kernel.org, krishna.chundru@oss.qualcomm.com, 
	ilpo.jarvinen@linux.intel.com, lukas@wunner.de, 
	sathyanarayanan.kuppuswamy@linux.intel.com, david.e.box@linux.intel.com, 
	vidyas@nvidia.com, linux-pci@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Mon, 30 Nov 2026 09:45:20 +0800, Yaxiong Tian wrote:
> The link is configured even when aspm_disabled is set: the FINAL quirks
> went through pci_disable_link_state(), which disables ASPM regardless,
> and this is meant to restore that behaviour.
>
> A link whose hardware really lacks ASPM support is not affected in
> practice: it never advertises ASPM, so clearing ASPMC is harmless.
>
> The L1 PM Substate enables are intentionally left alone.  They cannot
> take effect while L1 is disabled.

Three issues to consider here:

1) L1 PM Substates vs. disabling L1 in LNKCTL:

   Clearing LNKCTL.ASPMC prevents ASPM L1 entry, so ASPM L1.1 and
   ASPM L1.2 cannot take effect (PCIe r7.0, sec 5.5.1).  However,
   PCI-PM L1.1 and PCI-PM L1.2 (L1 PM Substates Control 1, bits 1:0)
   are entered from PCI-PM L1.0 when a device transitions to D1, D2, or
   D3hot via PMCSR (sec 5.3.2, Table 5-2 and sec 5.5.1), independent of
   LNKCTL.ASPMC.

   Because pcie_config_aspm_link(link, 0) is called here before
   aspm_l1ss_init(link), link->aspm_capable is still 0, so
   pcie_config_aspm_link() skips pcie_config_aspm_l1ss() and leaves any
   firmware-enabled PCI-PM L1.1/L1.2 bits active in PCI_L1SS_CTL1 (and
   later snapshotted by pci_save_aspm_l1ss_state()).  Commit
   eacf92a29af9 ("PCI/ASPM: Disable firmware L1SS on aspm-no-l1 /
   aspm-no-l1ss overrides") hit the same issue in
   pcie_aspm_override_default_link_state().  Before commit 30579eebba6a,
   FINAL quirks cleared L1SS via pci_calc_aspm_disable_mask().

2) Clearing LNKCTL on unquirked links when aspm_disabled is set:

   pcie_aspm_init_link_state() still runs when aspm_disabled is true
   (e.g., ACPI_FADT_NO_ASPM or _OSC denial of ASPM control, which only
   call pcie_no_aspm()).  Previously pcie_aspm_cap_init() returned
   without touching LNKCTL when L0s/L1 lacked mutual support.  By
   marking link->aspm_enabled = L0S | L1 and calling
   pcie_config_aspm_link(link, 0) unconditionally here, LNKCTL.ASPMC is
   now written (twice to each child and twice to parent) on every link
   lacking mutual L0s/L1 support even when no quirk applied and even when
   ASPMC is already 0, which goes against pcie_no_aspm()'s contract not
   to modify hardware state on systems without ASPM control.

3) Partial HEADER quirks and switch latency checks:

   - For quirk_disable_aspm_l0s() devices (e.g. Intel 82575/82598,
     Realtek RTS525A) where both ends still support L1, execution falls
     through this check.  If firmware left L0s enabled in LNKCTL,
     pcie_aspm_cap_init() records L0S_* in link->aspm_enabled and
     link->aspm_default even though it strips L0s before restoring
     LNKCTL.  Under POLICY_POWERSAVE / POLICY_POWER_SUPERSAVE (where
     pcie_aspm_init_link_state() skips pcie_config_aspm_path()),
     link->aspm_enabled temporarily reports L0s as enabled while hardware
     has it off until pci_enable_device() ->
     pcie_aspm_powersave_config_link() runs.

   - On a switch topology where a downstream endpoint has
     quirk_disable_aspm_l0s_l1(), returning early here skips
     pcie_aspm_check_latency(child), so upstream links are no longer
     constrained by that endpoint's DEVCAP acceptable L0s/L1 latencies
     as they were before 30579eebba6a.

Thanks,
Priyank
