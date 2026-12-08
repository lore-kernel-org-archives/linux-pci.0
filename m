Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705859;
	b=cX+zhWgR0qlTobW8dJcQvsK30khw0HwLmIwBxwA95QoB549HSraxkgy8GKZh97eih5g5
	 BiptUqxSSzea8NWn84r00s87k4HjXNM9v4YnHMmA6FbweuZjRV6hSBzgZuIuZ1AZClCiv
	 GHT7PnRV0+GhkodbvYUPs3zLJVpQhA3GOwmZpeG5HQdPGLKGNoIfvVurq74rw7Rr1Q6z/
	 +GGFG8JJ/8YozlaSFO2tHL+7/Soy17P9mIM/qeLFciJ1HN9dQily0KVgXdoWTQ0V9tgQS
	 61/JhEcUlSghH3ncNlrWn+V7NF5AuOV+8xuk3ECF75jbxBd/OydJO/+qBIU9hi0xMZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CQxKEEJnmF/9aR0vLUcsKnzIUUrW5Et5Xduz+OJdzrk=;
	b=JYc6pXyLH1qLvBI+4kQrLinhVoy3+7AGc6jZvap3yfy9w+qW3r2ybWaaqLUZvwQ0fCOr
	 QkS7UNshCkNsyIURJvwNRQhL98u1AhZvtr7AfbTtnJn5xlysxwUSGsRpeqTlJ8G6dNJrE
	 ShGLGvnvpffDHk9pv0CWgHwDKsCYV3+zDpA4OKZYOMyNGfTY+8Y1aT0dKg3/oBGmIE9JO
	 x6tEmNjU5c5lJ2uUp7xRM1eQJv7njJFWtowqdKLtBDI57rG/Y8xZiqUe5lIGhrC6BKVCL
	 SBR7eC0L+CRg8z59MbU/HWkd179ERSJ7WuhM9MNYHo93Mg/+lzu15Oz79bRB9QQTRiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=TmiUPq+u;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C80606A32F
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 04:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94C80606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=TmiUPq+u
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so4825430a12.0
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 20:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796705857; x=1797310657; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CQxKEEJnmF/9aR0vLUcsKnzIUUrW5Et5Xduz+OJdzrk=;
        b=TmiUPq+u2Q0rgZVqdhiuwkUFCn77ym6Rw3cxt9Tod8wCgSp16zS5swHQuXvJILwtx+
         Zuqwnwd5+EY6/TE2QyJzH96MLCoFU94oi2bGHoc+1J4XPy0mlUchGldCgATzksXosFn9
         qel2F8OdZir7gtOBlGeqVgXoqj+uy4wmSXfMQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705857; x=1797310657;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CQxKEEJnmF/9aR0vLUcsKnzIUUrW5Et5Xduz+OJdzrk=;
        b=1gogTy/4xABhHRl2enPTBtk6lreE4tyXZIJkqHFhuAfaro+jI4LbJqx15D8TsEcyH6
         XiQ9sZQU5ip7MhI9Ob+d3jtAxMYV2dPDH3zmIP5QsEl62QJrKmk0X9eXD1ufAS7SCUAR
         Q3DxSvORTFGLbb1vbj6lC8xNQuIsysxQRZ00OxX7iAVTYeCp1AxIwxzh6etWccfXvYqj
         r+epPVtzxGjkg4/CRgb5HtQyDuTDpOHLAlvdf3Rd8jW4E1j/X9niJenZL+EcbVlqaM2Q
         9bg7e2Z/0Fp1PoUK5/40OYfpMkqHeF7EjDwdtaMQta27an8IMOmhuaJ1jrKyep6JwHlZ
         lmtQ==
X-Forwarded-Encrypted: i=1; AL+hErGzSoWfi9f9QAC+UJECyR8zUp5k45kcCWFTpGGS1SeAGqwSPcSnGwGZwui9YWFEu45mpO4ZS8Eqy6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2l7ymG4RFauNZHBXR34bvuN4qWmSyNXmMoPcuXhZHEdjyJ425
	1rchpa84aq78tn2Eie+o07RbR282Ts+5s8wYR7obu3HCxi9i4nislYsMK4Q85SIUi4twu5+y6xT
	ziMzuQQc=
X-Gm-Gg: AZFdTZcVCMW0HR6ObqHHaIir0aP+sVv/8maAZK9ObJle1hJeUg2oCd1+XpQGHRs+rIT
	fl2RK+h8EEZbz5maxSGAxrcVF6kH8W9LrlQNSGn7kbkPH7t8Wc8rpF568AEZtp/f5xmbU6OyK4l
	xV60K8X3WoY5PIM8xvedF0huH7SvCKUPawvwUSGSjKy9EB0xhkrgH9SmqDIMRSHyOmQgHnkn/Fk
	zY2euBHNx4j9hvWigot4u6KFbvZkUtPrjVvWrD0RgMm+bav6oPBz7ZzIP2eYCELa0xHpTUYS5PN
	eNyHOds/hdzfMVj0due+HuSiG0SUFqOchDLrLk40LTcyJFzvhNoqJqjrOnskwqkawH3jwwPTXeO
	1FZSEb5tvcapTxqx81Y7DBCfxUCIqq/zL5Mq2hTAV63h2KJWYhMzTZuQt+W9OGeMR+GUdwKhcmf
	kppwXJC2dX32rBEaD0Q1eJPLJH9iqcUgxKk6Nz5pg6T5pXe1622t035njIxj9Mo2Nq+QlgGC3+s
	DnJ0R1DS4mNjO++e/mjzE6wQdgUARtb0csKhRTnXCvU9ZQYgw8j7CNJJx6633T2kaYEr6qgDTBD
	h8uO4gV/cUW7yN6G16PgQ1yjUlIgDj0axI9Jm/VtfxLRtx9karat190CJ8NyyUdgY7vqdhmZPTz
	g2Q==
X-Received: by 2002:a05:6402:2109:b0:6bc:a422:faa4 with SMTP id 4fb4d7f45d1cf-6bcc1c0fe86mr6543683a12.23.1796705857233;
        Mon, 07 Dec 2026 20:57:37 -0800 (PST)
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com. [209.85.208.50])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfcd34csm3635544a12.17.2026.12.07.20.57.36
        for <linux-pci@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:57:36 -0800 (PST)
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so5728987a12.2
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 20:57:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGILEhs0stMnui/wnjCwSZMZSjGlVvtB0BqqS5CpZa+dw1CJkTHOn5QHls/lPE0UUWOdhQD8oA+GK8=@vger.kernel.org
X-Received: by 2002:a05:6402:1f87:b0:6b1:b97b:745 with SMTP id
 4fb4d7f45d1cf-6bcc1d1ef26mr7027254a12.29.1796705856073; Mon, 07 Dec 2026
 20:57:36 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-8-alexei.starovoitov@gmail.com> <CAHk-=wjhFNqv9CYa8FVhsZeQ5MHysk9Far4ONPK-YQ_cWZfWzA@mail.gmail.com>
 <DNETWU894459.MXG4RIXG1QAN@gmail.com>
In-Reply-To: <DNETWU894459.MXG4RIXG1QAN@gmail.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 7 Dec 2026 20:57:19 -0800
X-Gmail-Original-Message-ID: <CAHk-=wh6e+2wqiuvnQc2zO23dBJk=qkKptvN+nBeQrSYfEOObg@mail.gmail.com>
X-Gm-Features: Aa3M54qHCknD0IAhLKvCsop9ibeLIa5MmHJB_l3C54XIWww7l7-0jYlLyDGNmXc
Message-ID: <CAHk-=wh6e+2wqiuvnQc2zO23dBJk=qkKptvN+nBeQrSYfEOObg@mail.gmail.com>
Subject: Re: [PATCH bpf-next 07/12] net: bpf_nic: Add a driver for igb
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, linux-pci@vger.kernel.org, 
	iommu@lists.linux.dev, gregkh@linuxfoundation.org, kuba@kernel.org, 
	bhelgaas@google.com, robin.murphy@arm.com, saeedm@nvidia.com, 
	leonro@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 7 Dec 2026 at 13:47, Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> As a stopgap we can add a macro like [..]

Ahh, ok, so it's kind of similar to the system call interface issues,
and that macro you (don't really) suggest would be kind of similar to
the (even more disgusting) SYSCALL_xyz wrapper games we play.

But:

> Now BPF has support for 6+ arguments. So both bpf trampoline and
> struct_ops can be redesigned to pass arguments in a natural way.
> Then the prog will be a normal C function without macros and casts:
>
>   SEC("struct_ops")
>   int igb_poll(struct bpf_nic *nic, struct bpf_nic_poll *poll)
>
> This might improve performance too, since copy to stack
> will be gone and the cost of bpf trampoline and calling from
> kernel into bpf via struct-ops will be lower.

Yeah, at least for bpf it sounds like you should be able to walk away
from that horror. That would be nice.

For the system call tables, we kind of can't.

With compat layers and things like various other odd architecture
issues (sign extension rules by ABI not necessarilyl honored by user
space, odd register pairing rules for 64-bit arguments on 32-bit
targets etc etc) the system call side pretty much is what it is.

Thanks for looking into it,

             Linus
