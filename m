Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797564111;
	b=tq2vPGmhKaxbAR3NnC+xXKMvgA9Fjd34MSNq3z9wJwdR7K5FbdVI7tZuDpM+hifYI2tH
	 UYDgelmRE86hr/wNlIyLEVs+OaTQI0vyIDa698aYj2nFyYZQtHUQyPuR1gVcjYcQ1DXd5
	 C5ysiay6LpRbBibmNal39vWzIQUgOpamJp7nEyUdDlpLLH+5H149oH/Kuaae42i8MQ5DZ
	 5VYVJokw5D55C2vGru7a/A1isyQ7II0IzAkk57IFWuO8sVcFUctkZ7fkHs5TQPQmDQ6og
	 WkunjXNApqCPq1lfSzP6gtGIZX8M7sLXf6QIQovMsyT1RYoP2ZmWOlhCLXkJh25Ff9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JK6hNZ5vGSm0ZLrde4Ecg/9HrKu8ajRdT90K+AfeB80=;
	b=iqgeqbvmYKBy+9NeFKX/oW9nMGbfdQOuul3+703FNLsUb1Dk8xmmJmW564HBeT5WIXQt
	 mBWqr5mX2mtKriWWHlDlcIzXbMdgl4WTvd/34hlUQTBzetMzBRj2U0fKeJKKLXuWnRcEc
	 9db0wkTk7AmLFPXM0RsarPzEn6Md/D6xYxOFECfQ4pZSYXHuohZ/xUH4VeX1zgYgnN2uh
	 WEQxrLtLihH0GOMHnuZsp8IQrYsF2bg0G5URHeYiXQ9T02eL0Ufk3O4XMunUdAAqT632c
	 WzgeReEWqBW7ydyTBmfv5TgXeiQF40fs5LanZ12c6CaHqdrigVbuyFayGHZCEp62vWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDNgda5R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29189606A339
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 03:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29189606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDNgda5R
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a18d15c4cso2308766eec.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 19:21:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797564110; cv=none;
        d=google.com; s=arc-20260327;
        b=TCavjnipgHGl6jD/I/L51mwkQSSnzgEu0fPugLfAZOmfcjxspBol63E9ktH0t8BcUp
         hSOR0mVj3wHcUIn7CcQfDYCuLCLp4rCNsQ6F8oCcHXFaqa/WaSYW9ph2/rG5Ghi5pjdx
         hIoT9FpMn4VAgsO8/6mt0oNiG4WYZOH+NN+kGHhaTMkM4vbfKUQEMGFSIiXt7UAb7JZH
         tI/6ZhNBc1Xplk4IeVfr50ij0WFLCoF3qfNMVt5g8jqzGyg4j1tjOAorVVimZGNkq+W0
         L1QPRc2WV6xNx2gm4FOAoneiQoFH+DONntSuWyKjmAMM99IG3rXdnW/H3IKfmP5LNXFW
         PwhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JK6hNZ5vGSm0ZLrde4Ecg/9HrKu8ajRdT90K+AfeB80=;
        fh=9vCIjW82xVyAFQYW3OYv/bTppum5IaGh3B4aGy3LA+A=;
        b=F8EsbdE1QDgEdshfzUEKgenC0frb7qM8baIDc2VtDKd78VGxLDhWRShIZJh0icAD40
         SNZdNtQDtYhPfVvUHub0y4gNLaad2ulki/uoU9Plg420tZyf0ArkRU+1PSFp00AD1Gb8
         Ky+KbRIAeR/2mYMGh50beDUI2SyheoLeEeUVGLigu7roM74A9EPRYGDlatzmdSJsGoqB
         UHL8xWY/vlqy/zZ/H5op3LIN4m8eO6OLKAtSblc2RVxArsqeEcOsWlWeabTzqv/UCtsQ
         fu74UTRk9qZVZ6v771m6P+g+pBRW+IpZa0HjHpXnzlgY6wdvtPrIt6DHqHgpnx7BP68B
         lDPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564110; x=1798168910; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JK6hNZ5vGSm0ZLrde4Ecg/9HrKu8ajRdT90K+AfeB80=;
        b=NDNgda5RIfH9/IzWFXNjpYK+w+mRgePifaJoHysEzMxjsWPTgDgAPobVl5Uo+X6OZg
         1gh6hTmPrU++YXC1D5nrGU4p3jW+OzuOUooJz080VnVlNDbo68GHjsk6yPtb/H8tshCY
         7LBynqxfRQ/Vh9dUUHMhcGTyVKxQFgxh84CQeHdosoevkhfi3ZSVj5NH9i1CfBuxQTMj
         LChdW4Q2+AzeY1LQ5ctrMFM5ShIIENalqrcaG30oM4lpJj7f6p0r/fhgHqn20ONMM6E6
         NzOQpot7FvnkxD44Apfj5t79Tk3O/y2CnFG1qKIt/LNHloWk97CKlbO6PtGPoLTd0DX+
         1ppw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564110; x=1798168910;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JK6hNZ5vGSm0ZLrde4Ecg/9HrKu8ajRdT90K+AfeB80=;
        b=AOtJjzvLmtZexSeNR5jL7y0N4yOyT81zDozTS57kmB8ek0sy0baDCEPcihRAoBpH+k
         65EFn3Wo9gJ0dHycJb8aj2xFrHuVrW42zw4cCEwU/eUwIfQnv0h+7ElqwQSRUc4GS/R7
         7qMwHbLtyE8ZC/CGdagE8vz+/2mX9sISy5yJXhrEa91MR+EILzTSBcBZHW5+0d4n2G4S
         ehJEppYZ6gvdcYR3kCz9QDa6TEjBtd7IMSMWsFDBjGGDLwmi/vJu7CxbGE9Bh1poteBk
         1BHT9uYhVzIsZi4wh+wlz0cqtwvr043nvVtXYoqfaD4l8j3j0tWF82rUJFIMyyZ9CIr6
         1y6Q==
X-Forwarded-Encrypted: i=1; AL+hErEmJ/PdeKgysK4/iEVz1AACG497FWSToRc5uTF+40oXN7tCvif6hHkXloKAOAvlOk+UaQcNr6uJ4qs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2jcE5+OJEGPyOUf9JiHx9N1X8A5Cb/4S+PTpFFSBDGXMKCjWk
	MJmULSJ41LjBe77BmTsTjUGf1iv2gCnIBvw6gmtEU6CFZAi/k9/fDo6riFLngqgcTDSb8lJF/aQ
	urSsU2YsY5zoCkAjJCQ5y8XKVJMGAXtw=
X-Gm-Gg: AZFdTZc2Vuq1Nsty5FtEgA7uRhkbmtKLEm4IgRZCazjb8cXD98lvx+kW6BLbTjoVcLQ
	kFuJkFr9TDIPSz8da5n29pURbDuzfrHTaFYp0u23IbihO/AYVmRW3yULKsxHI46PHs3zJmVS/mR
	9DNplofZUXPpAaObdwbDPppz2okLaMFzAJU3N79qFNGqLnGHVCnW0x5j6+25jKPgi0Jfmwc9vsJ
	+HL+3lDhKhs6X6POyobMfGbl02wSbAk6uj2IvhAOlgdSwtTtcZZ6r21zxkhnnD3/Kc44SZDNHIG
	cIS8kNQk4yB6SBilp8rNNvvr4WSn/tSQhD2BrQzkkm+P/LpLPiyofkfoE5yXHMlAs2QkbVQ7kjx
	5I+VEUFdUOYxtSM0eUflmqRKucaOrEtq3/YipCaBNqIgGEBFn7+EUW4zqtGgKO+KhwdPu//Y+OM
	pZ
X-Received: by 2002:a05:7301:e22:b0:387:43db:4d6 with SMTP id
 5a478bee46e88-38a84d4023bmr994843eec.5.1797564110060; Thu, 17 Dec 2026
 19:21:50 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208153708.130491-1-tiala@microsoft.com> <179748894334.62896.6855413115132089696.b4-reply@b4>
In-Reply-To: <179748894334.62896.6855413115132089696.b4-reply@b4>
From: Tianyu Lan <ltykernel@gmail.com>
Date: Fri, 18 Dec 2026 11:21:34 +0800
X-Gm-Features: Aa3M54rFGRTx0C7Pmq9cBAaeqEP5G5XKZRSp1NdN7WwTwIGER78E3ufFklIwEgM
Message-ID: <CAMvTesC2mWkyf9oJCrgF8ogvDi85HVt-P0xxc095TqO1NTSgKQ@mail.gmail.com>
Subject: Re: [RFC PATCH 1/1] PCI: hv: Keep MSIX table decrypted in the CoCo VM
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: bhelgaas@google.com, haiyangz@microsoft.com, wei.liu@kernel.org, 
	decui@microsoft.com, lpieralisi@kernel.org, kwilczynski@kernel.org, 
	mani@kernel.org, robh@kernel.org, Tianyu Lan <tiala@microsoft.com>, 
	linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pci@vger.kernel.org, mhklinux@outlook.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 2:29=E2=80=AFPM Manivannan Sadhasivam
<manivannan.sadhasivam@oss.qualcomm.com> wrote:
>
> On 2026-12-08 23:37 +0800, Tianyu Lan wrote:
> > MSIX table should be decrypted in the CoCo and hypervisor
> > may get guest interrupt information to emulate
> > interrupt deliver.
> >
> > MSIX table locates in the PCI Bar and these MMIOs are mapped
> > as decrypted now in the CoCo VM. PCI device with T-Disp support
> > in CoCo VM may support decrypted MMIO and so the MSIX also may
> > be mapped as decrypted in the MSI core code.
> >
> > To keep MSIX table to be mapped as decrypted in T-Disp case, remap
> > the table in PCI Hyper-V driver and T-Disp capability check will be
> > added in the future.
>
> No sob? Please read Documentation/process/submitting-patches.rst
>
> - Mani

Hi Manivannan:
     Thanks for your review. Will add in the next version.


--=20
Thanks
Tianyu Lan
