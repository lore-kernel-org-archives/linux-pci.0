Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798831606;
	b=KYJ3OgOZfWJTBbS3nEIuLqHRNKM96Bpc73vGv/ufNdVNtEA653s1TC4DoKT04XdzIaxW
	 AA7iVfa/WaV4xei+rLShBaG/JFgznG/WpPWAhmCabXoXsdwACyekU1muR+4XaCSfMrDul
	 g7vdPF/5FKK0XR8H2ELnytbjpy33o0X6hPxzNIn82SwSjrZfAI6+8orXoqu7INrrFhyKr
	 BBPM9LAYwRatw/a5Hz59m+/gHLUPGViceFdqduFpKMBYkXjK5cE0nbmO0zUTjZaJyrmlh
	 lu07JOOVnw7p4k0EiaFGBgmTyNnJe2aoeqg1H2UmcSoHBJUnH7KENfMgfK/bKnME+ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798831606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dFcubZ9w2KvBbJUk6xoN5PYL+/tshHf/rw24rX1gUVo=;
	b=sIatYc0XOK/FfUvc0Ltece/QPeY6ydjkzZEP9Bh6cAxcsVj8VnlqC59gzl+W3m7NuXah
	 ENy4OMJ6Ym+2nKQURAP7w/LcUvhEwIU8Jgu9PaYtFdFL22ZQVmJqZNBGROoQO0DqW80Ou
	 FDDkm6roGuBJwwXIUlGZrhI9R+KVkLwFE+3IAFpwGdG7vKFJcQmvB9gRs2dktyJN4d7nz
	 7hF6QdKZaYlul3I6bv2Kps5aQZl/St7zNtb4U1EBKQvetgwKfy27zqy4G21zCkQvqT1+y
	 74qjdnCGZOOfPogZOIpcR1TFfbmLL8r6QQAOfVYPchEnNvxws+mvCLhDbnIghNlu3fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WfiPbXIW;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB111606A31F
	for <linux-pci@vger.kernel.org>; Fri,  1 Jan 2027 19:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB111606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WfiPbXIW
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bce26e95d6so2132174a91.3
        for <linux-pci@vger.kernel.org>; Fri, 01 Jan 2027 11:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798831605; x=1799436405; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dFcubZ9w2KvBbJUk6xoN5PYL+/tshHf/rw24rX1gUVo=;
        b=WfiPbXIWO9rH0rsEbMNNIkTwkYCK/lCDQ+fKIX8ToZmTx0ewipkbBFYnjmf/qVvSQB
         I0w0ImJSv6sK0hpWQTJFhQ3Q9DWNeBCFgCVzXxDE/oPZ1o5CxgX/RtwywDrt5HauJoxL
         dQ1+pjV2s4B+BR5v2ep7vgicQk5jUjvTLDj+EOvK97XJJi4UA1CiYlubyUUxgbNBWXK5
         eRSroAoar1iwXYxvD8gd3UzOXHBEIuyjitNJRngT+3uXNYuTMChjxTktgI+X9f2OcT6u
         jTySac+318UXQfToSdnqtUn7wp5lFZLg3xapt03XNPwyqw/g80nsWhBLg2KVo8OemgYR
         fzSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798831605; x=1799436405;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dFcubZ9w2KvBbJUk6xoN5PYL+/tshHf/rw24rX1gUVo=;
        b=shQRW9R0lDMk+jEIMLJiake6K7nQwUpHSlA1m9E/58lnUURXWU5VxEc54TtfmvsfRR
         fHKE4O3rBhYtvw32cp48Q60d3Mavg+Z0aQYzOcgU6BtbbuRjz3V41yfK1DKgSdV3GqnA
         lU24/b7Sgge2bxJpfswSUCTY/QAxIqZhzHF/QDDvOa8qSuit+qbD2EuBXOO1ZutEqr/W
         Lln9qGWw5weB1JHm4s3fWbzg6oA4Tv1RgZyqPAqBhWnY+xWcGKrdJF6JASgsQnfv09dh
         +ipx+8mZd1SSVa9VAF6isYpRgl6SYzbSkVOFpMryqBvHl3YUUwSQstlBOjWwgIzgZphP
         RdIA==
X-Forwarded-Encrypted: i=1; AL+hErGvCTglnqVebBwQNUg2ECm+DmF3m5DVN47u62xslZJiSlc4xyZpgMcCYTf0J4S4Vma3/XT8hid1FWM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA997ymPck3GmiYBdUyZgriuKmZRjv3GIuENoQvVKSKxqo8R5X
	O5Hr8PFW08JFRI6UtW1Wf0il0Toew+0OdiAxegVzzLcRbe8kuKehzjE3qnlg6b7N/85egSawpqq
	KxQdnaP/0WBRQl99icQr5uY8VEg+q+jHHUA==
X-Received: from pjso13.prod.google.com ([2002:a17:90a:c08d:b0:3bb:70fe:b974])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3b82:b0:3bc:93e7:4e91 with SMTP id 98e67ed59e1d1-3bc93e75195mr10798908a91.61.1798831603710;
 Fri, 01 Jan 2027 11:26:43 -0800 (PST)
Date: Fri,  1 Jan 2027 19:26:43 +0000
In-Reply-To: <CAON=wbVEuJS0uA2_rRpFPX-ftm4VOmyX7E5gh8Vf1n5GkLDYLQ@mail.gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1798003391.git.rathodpriyank@google.com> <CAON=wbVEuJS0uA2_rRpFPX-ftm4VOmyX7E5gh8Vf1n5GkLDYLQ@mail.gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20270101192643.1826348-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 0/7] PCI: Avoid accessing unresponsive devices during
 capability search and resume
From: Priyank Rathod <rathodpriyank@google.com>
To: Denys Williams <denys@netfix.net.au>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Denys,

Thanks for sharing the backtrace and testing the series on real hardware.

Your SysRq capture is a direct match for the failure path this series
addresses:

- RAX=0xffffffff with RCX/R13=0xffc and R14=0x1d2 (remaining __ttl) inside
  pci_find_next_ext_capability() is the 480-iteration loop on 0xffc that
  patch 1/7 breaks out of on the first all-ones read.
- Reaching it through pci_restore_vc_state() during pci_pm_runtime_resume()
  matches patch 3/7 (skipping the three VC extended capability walks when
  no VC state was saved) and patch 6/7 (skipping pci_restore_state() once
  power-up from D3cold fails to reach D0).

If the intermittent D3cold failure happens again on your patched kernel,
here is what to check in dmesg to confirm the recovery path was hit:

1. Look for a ratelimited message on 0000:01:00.0 (or its downstream port /
   GPU 0000:02:01.0 / 0000:03:00.0) from patch 6/7:
   "Unable to change power state from D3cold to D0, device inaccessible"
   or "refused to change power state from ... to D0", or a link-wait
   bailout from patch 5/7.
2. Confirm that closing the DRM fd / exiting rpm_resume returns promptly
   instead of pinning a CPU in pci_find_next_ext_capability() /
   pci_mmcfg_read().

If you'd like to actively stress the D3cold resume path without waiting for
a random hit, running rapid runtime suspend/resume cycles (e.g. toggling
power/control or repeatedly opening/closing the DRM node after autosuspend)
with dynamic debug enabled on drivers/pci/pci.c and drivers/pci/pci-driver.c
would also help confirm whether 0000:01:00.0 is the function going
inaccessible.

If you do catch a recovery event on the patched kernel (or after more soak
time), a reply with the dmesg snippet--and a Tested-by: if you're
comfortable adding one--would be very helpful for the series.

Thanks again,
Priyank
