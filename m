Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626637;
	b=FhLmZdXghRXfMUdK5dPKygGkDrR21ENfqvTiZYwGnh3Ucg9TyefnZMeKRjgIXZS6iSB3
	 luz8RRNeJXGWVjb4rfPLE5oZQBWPa9//QL13k5Bl3Z4nhu6Gx755N8xkir2gXHZzC4r9C
	 MfTr9SdGcyK02GVlm6T3xMx7Y0S1Z21h7AtchNjo0vsZfkRkjrY0rG7KG0hvjuvVLUUyA
	 TIoD7cRl9XuSJW7aUkZtyeNi5wYQLWt/x9C5w0uOyJb5N9oKmAWdN0qIFPNV6k95LksSb
	 C/MGP0u1Ud5iLyK0Y7LIh1NkQs87fyUGr0H+WTva9XoZnQSI5ZMr8Jsd81G5xoCJGZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626637;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jk7EEtu1WakLP7/rFjn/uV76MMKWeAONALXNpLOaLas=;
	b=Ue5K0v4UeYXEutW4Hwo3tXQhL+/tomR0BjK8RywHXUzKxP7w0wUKHG5cWNkQKYp/fTU/
	 m37inqC3U+f8djvaxIx8axRyFvyoayJibtXmNHnNc0NlaN09DFIyL5vdYm4chzPi2oecI
	 WmC/5r0h7ClwAOqBmVIiZgGiDE5YqkKmZaFPLhsEVWdfPM8ThziLUsIDdPVajvYwYt+L3
	 vngwzkLWqxYunU/Kno6pSRGgaWQD8tj7TpiQZBsOTSobVu8omXrE94VVc/PLlT4lanvwP
	 3JOopUjcWzjlD0vfiiIzaAzHIR3/unt66r71MijAOI7LfQiNAIIc2pWZ5tqRfxcg2mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmVTMgEX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B62606A326
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 06:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmVTMgEX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5AE81F00A11;
	Mon,  7 Dec 2026 06:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796626636;
	bh=jk7EEtu1WakLP7/rFjn/uV76MMKWeAONALXNpLOaLas=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HmVTMgEXBRIGMbfg9jp7bc/8fikZMQJdByqREbMaNZLByf5js8wJoQmHlssJul1/C
	 Q2RzMe5e7gFsItcuMnmGrNHE9wYFu5CEfEOgtWEW/rsNAh8rr6p6XjFwP2HTFY6Sck
	 5SKgafUnI3XdgAXA0uysKlYj3utO55eJLXH0Mm5Dv4v4qNOzonkVl7dm4q3BGg5cd/
	 3SVgRr9SDoHQTfdWXHkdqToq5rq/5iGbnVyskQmFWf9qOjBlVDMf3JKk2F3vtnjubX
	 oPcPoK9imRTAZ8JN1AKg1+JeUFVj+iog6OQou27Cq9PY4SyUSm5D+II7waxcF42ZxI
	 ItYCAjpTAyt4Q==
Message-ID: <sashiko-outbox-253431@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] PCI/PM: Reject invalid PMCSR when checking PME
 status
Reply-To: sashiko-reviews@lists.linux.dev
To: xianhutan@asrmicro.com
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261207064358.1565299-1-xianhutan@asrmicro.com>
References: <20261206000451.GA1174821@bhelgaas>
 <20261207064358.1565299-1-xianhutan@asrmicro.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 06:57:16 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI/PM: missing Fixes trailer for pci_check_pme_status() bug fix
--

commit a905b261676b3a209a8c4015d4ef1c5b8cf1de12
Author: Xianhu Tan <xianhutan@asrmicro.com>

> PCI/PM: Reject invalid PMCSR when checking PME status
>
> pci_check_pme_status() reads the PMCSR and checks the PME_STATUS
> bit without validating the value read from the device.
>
> If the device or its upstream bridge is inaccessible, a
> configuration read may return all ones. Since bit 15 of 0xffff
> is set, the PCI core incorrectly interprets the value as an
> asserted PME_STATUS bit and reports a spurious PME event.
>
> This can cause an unnecessary runtime resume of a suspended
> device.
>
> The issue occurs in pci_pme_list_scan(), which scans devices
> on the PME list and calls pci_check_pme_status() to check
> their PME status.
>
> Use PCI_POSSIBLE_ERROR() to reject an invalid PMCSR value
> before checking PME_STATUS.
>
> This also prevents writing the invalid PMCSR value back to
> the device when clearing the PME status.
>
> Tested on:
> - ARM32 platform with PCIe endpoint.
>
> Test cases:
> - PMCSR read returns 0xffff: no false PME event is reported.
> - Normal PME status handling remains unchanged.
>
> Signed-off-by: Xianhu Tan <xianhutan@asrmicro.com>

[Severity: Low]
This fixes a bug in pci_check_pme_status() where an unvalidated PMCSR
read returning 0xffff causes spurious PME wakeups and an invalid
write-back.  Should this include:

  Fixes: 58ff463396ad ("PCI PM: Add function for checking PME status of dev=
ices")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207064358.1565=
299-1-xianhutan@asrmicro.com?part=3D1
